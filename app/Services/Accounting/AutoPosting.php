<?php

namespace App\Services\Accounting;

use App\Models\Account;
use App\Models\CreditPayment;
use App\Models\Expenses;
use App\Models\FixedExpense;
use App\Models\JournalEntry;
use App\Models\PaymentMethod;
use App\Models\PurchaseInvoice;
use App\Models\Sale;
use App\Models\SaleReturn;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\DB;
use RuntimeException;

/**
 * Automatic posting: keeps one ledger entry per sale, purchase, supplier
 * payment and expense in step with the record, using the account mapping.
 *
 * The first posting is dated the record's own date. When a record changes
 * later (a customer pays off credit, an item is returned, a purchase line
 * goes back) its entry is reversed and posted again on the day of the change,
 * so earlier periods keep what they showed and the difference lands today.
 */
class AutoPosting
{
    // source => entry source_type, and what the settings page says about it.
    public const SOURCES = [
        'sales' => [
            'type' => 'sale', 'title' => 'Sales', 'icon' => 'bi-cart3', 'unit' => 'sales',
            'description' => 'Each sale: money received (or customer credit), income per category, discounts, shipping, and the cost of what was sold out of stock. Returns and credit paid off later correct the entry.',
        ],
        'purchases' => [
            'type' => 'purchase', 'title' => 'Purchases received', 'icon' => 'bi-box-seam', 'unit' => 'purchases',
            'description' => 'Each received purchase: the stock that came in, paid in cash or owed to the supplier. Goods sent back correct the entry.',
        ],
        'supplier_payments' => [
            'type' => 'supplier_payment', 'title' => 'Supplier payments', 'icon' => 'bi-cash-coin', 'unit' => 'payments',
            'description' => 'Each payment towards supplier credit, including a deposit paid on receiving: the debt paid off, from the "purchases are paid from" account.',
        ],
        'expenses' => [
            'type' => 'expense', 'title' => 'Shop expenses', 'icon' => 'bi-receipt', 'unit' => 'expenses',
            'description' => 'Each expense recorded by a shop: the shop expense account, paid from the "expenses are paid from" account.',
        ],
        'fixed_expenses' => [
            'type' => 'fixed_expense', 'title' => 'Fixed expenses', 'icon' => 'bi-calendar2-check', 'unit' => 'fixed expenses',
            'description' => 'Each fixed expense (rent, bills): the fixed expenses account, paid from the money account chosen on it.',
        ],
    ];

    /** Memo of looked-up accounts for this request. */
    private array $accounts = [];
    private ?\Illuminate\Support\Collection $methods = null;

    public function __construct(private JournalService $journal, private AccountMappingService $map)
    {
    }

    public static function type(string $source): string
    {
        return self::SOURCES[$source]['type'];
    }

    /*
    |--------------------------------------------------------------------------
    | Records
    |--------------------------------------------------------------------------
    */

    /** Every record of a source that may be posted (any date). */
    public function query(string $source): Builder
    {
        return match ($source) {
            'sales' => Sale::query(),
            'purchases' => PurchaseInvoice::query(), // received only (global scope)
            'supplier_payments' => CreditPayment::query(),
            'expenses' => Expenses::query(),
            'fixed_expenses' => FixedExpense::query(),
        };
    }

    /** The column (SQL) holding a record's date. */
    public function dateColumn(string $source): string
    {
        return match ($source) {
            'sales', 'expenses', 'fixed_expenses' => 'created_at',
            'purchases' => 'coalesce(received_at, purchased_at, created_at)',
            'supplier_payments' => 'coalesce(paid_at, created_at)',
        };
    }

    /** Records dated on or after $date. */
    public function since(string $source, string $date): Builder
    {
        return $this->query($source)->whereRaw('date(' . $this->dateColumn($source) . ') >= ?', [$date]);
    }

    /** Ids of the source's records that have a live entry. */
    public function postedIds(string $source)
    {
        return JournalEntry::select('source_id')->where('source_type', self::type($source))->where('status', JournalEntry::POSTED);
    }

    private function find(string $source, int $id): ?Model
    {
        return match ($source) {
            'sales' => Sale::with(['items.product' => fn ($q) => $q->withTrashed(), 'customer', 'paymentMethodSetting'])->find($id),
            'purchases' => PurchaseInvoice::withOrders()->with(['items.product' => fn ($q) => $q->withTrashed(), 'supplier'])->find($id),
            'supplier_payments' => CreditPayment::with('invoice', 'supplier')->find($id),
            'expenses' => Expenses::find($id),
            'fixed_expenses' => FixedExpense::find($id),
        };
    }

    private function date(string $source, Model $record): ?string
    {
        $date = match ($source) {
            'sales', 'expenses', 'fixed_expenses' => $record->created_at,
            'purchases' => $record->received_at ?? $record->purchased_at ?? $record->created_at,
            'supplier_payments' => $record->paid_at ?? $record->created_at,
        };

        return $date ? \Illuminate\Support\Carbon::parse($date)->toDateString() : null;
    }

    /*
    |--------------------------------------------------------------------------
    | Sync
    |--------------------------------------------------------------------------
    */

    /**
     * Bring one record's entry in step with it. Returns "posted",
     * "reposted", "reversed", "unchanged" or "skipped".
     */
    public function sync(string $source, int $id): string
    {
        return DB::transaction(function () use ($source, $id) {
            $type = self::type($source);
            $record = $this->find($source, $id);
            $existing = JournalEntry::with('lines')->where('source_type', $type)->where('source_id', $id)
                ->where('status', JournalEntry::POSTED)->lockForUpdate()->first();

            $date = $record ? $this->date($source, $record) : null;
            $counts = $record && $this->counts($source, $record) && PostingSettings::covers($date);
            $lines = $counts ? $this->merge($this->lines($source, $record)) : [];
            $today = now()->toDateString();

            if (count($lines) < 2) {
                if ($existing) {
                    $this->journal->reverse($existing, max($today, (string) $existing->entry_date?->toDateString()), $record ? 'No longer has anything to post.' : 'The record was deleted.');

                    return 'reversed';
                }

                return 'skipped';
            }

            if ($existing) {
                if ($this->sameLines($existing, $lines)) {
                    return 'unchanged';
                }
                $this->journal->reverse($existing, max($today, $date), 'Changed after it was posted.');
            }

            $this->journal->post($this->header($source, $record) + [
                'entry_date' => $existing ? max($today, $date) : $date,
                'source_type' => $type,
                'source_id' => $id,
            ], $lines);

            return $existing ? 'reposted' : 'posted';
        });
    }

    private function counts(string $source, Model $record): bool
    {
        return match ($source) {
            'purchases' => $record->status === PurchaseInvoice::RECEIVED,
            default => true,
        };
    }

    private function header(string $source, Model $record): array
    {
        return match ($source) {
            'sales' => [
                'description' => 'Sale #' . $record->id . ($record->customer ? ' · ' . $record->customer->name : ''),
                'reference' => 'SALE-' . $record->id,
                'shop_id' => $record->shop_id,
            ],
            'purchases' => [
                'description' => 'Purchase ' . ($record->invoice_number ?: '#' . $record->id) . ($record->supplier ? ' · ' . $record->supplier->name : ''),
                'reference' => $record->invoice_number ?: 'PO-' . $record->id,
                'shop_id' => $record->shop_id,
            ],
            'supplier_payments' => [
                'description' => 'Supplier payment' . ($record->supplier ? ' · ' . $record->supplier->name : '')
                    . ($record->invoice ? ' · invoice ' . ($record->invoice->invoice_number ?: '#' . $record->invoice->id) : ''),
                'reference' => 'SP-' . $record->id,
                'shop_id' => $record->invoice?->shop_id,
            ],
            'expenses' => [
                'description' => 'Expense · ' . $record->title,
                'reference' => 'EXP-' . $record->id,
                'shop_id' => $record->shop_id,
            ],
            'fixed_expenses' => [
                'description' => 'Fixed expense · ' . $record->title,
                'reference' => 'FEXP-' . $record->id,
                'shop_id' => $record->shop_id,
            ],
        };
    }

    /*
    |--------------------------------------------------------------------------
    | Lines
    |--------------------------------------------------------------------------
    */

    private function lines(string $source, Model $record): array
    {
        return match ($source) {
            'sales' => $this->saleLines($record),
            'purchases' => $this->purchaseLines($record),
            'supplier_payments' => [
                $this->line($this->general('payable'), (float) $record->amount, 'Supplier credit paid'),
                $this->line($this->paidFrom($record->paid_from_account_id, 'purchase_payment'), -(float) $record->amount, 'Paid to supplier'),
            ],
            'expenses' => [
                $this->line($this->general('shop_expense'), (float) $record->amount, $record->title),
                $this->line($this->paidFrom($record->paid_from_account_id, 'expense_payment'), -(float) $record->amount, 'Paid'),
            ],
            'fixed_expenses' => [
                $this->line($this->general('fixed_expense'), (float) $record->amount, $record->title),
                $this->line($this->paidFrom($record->paid_from_account_id, 'expense_payment'), -(float) $record->amount, 'Paid'),
            ],
        };
    }

    /**
     * Income is credited on what was originally sold (sold now + returned),
     * returns are debited to Sales Returns, cost covers what is still sold.
     * The money side is the sale's net value: the unpaid part on customer
     * credit, the rest in the payment method's account.
     */
    private function saleLines(Sale $sale): array
    {
        $returns = SaleReturn::whereIn('sale_id', $sale->items->pluck('id'))
            ->groupBy('sale_id')->selectRaw('sale_id, sum(quantity) as qty, sum(amount) as amount')->get()->keyBy('sale_id');

        $lines = [];
        $net = 0.0;

        foreach ($sale->items as $item) {
            $wholesale = $item->sale_type === 'wholesale';
            $category = $item->product?->category_id;
            $returned = $returns->get($item->id);
            $gross = ((float) $item->quantity + (float) ($returned->qty ?? 0)) * (float) $item->price;
            $discount = (float) $item->discount;
            $returnedAmount = (float) ($returned->amount ?? 0);

            $lines[] = $this->line($this->product($category, $wholesale, 'income'), -$gross, $wholesale ? 'Wholesale sales' : 'Retail sales');
            $lines[] = $this->line($this->general('discount'), $discount, 'Item discounts');
            $lines[] = $this->line($this->general('sales_returns'), $returnedAmount, 'Returned by customer');
            $net += $gross - $discount - $returnedAmount;

            $cost = (float) $item->quantity * (float) ($item->product?->purchase_price ?? 0);
            if ($cost > 0) {
                $lines[] = $this->line($this->product($category, $wholesale, 'cost'), $cost, 'Cost of goods sold');
                $lines[] = $this->line($this->product($category, $wholesale, 'inventory'), -$cost, 'Stock sold');
            }
        }

        $lines[] = $this->line($this->general('discount'), (float) $sale->bill_discount, 'Bill discount');
        $lines[] = $this->line($this->general('shipping'), -(float) $sale->shipping, 'Shipping charged');
        $net += (float) $sale->shipping - (float) $sale->bill_discount;

        $owed = min(max(0, (float) $sale->remaining_amount), max(0, $net));
        $lines[] = $this->line($this->general('receivable'), $owed, 'Customer credit');
        $lines[] = $this->line($this->saleMoneyAccount($sale), $net - $owed, 'Money received');

        return $lines;
    }

    /** Stock in at the buying price; paid in cash, or owed to the supplier. */
    private function purchaseLines(PurchaseInvoice $invoice): array
    {
        $lines = [];
        $total = 0.0;
        foreach ($invoice->items as $item) {
            $amount = (float) $item->quantity * (float) $item->purchase_price;
            $total += $amount;
            $lines[] = $this->line($this->product($item->product?->category_id, false, 'inventory'), $amount, 'Stock received');
        }

        $lines[] = $invoice->payment_type === 'credit'
            ? $this->line($this->general('payable'), -$total, 'Owed to supplier')
            : $this->line($this->paidFrom($invoice->paid_from_account_id, 'purchase_payment'), -$total, 'Paid to supplier');

        return $lines;
    }

    /**
     * The money account a payment was made from, as recorded on it; the
     * mapped default when none was recorded or it is no longer usable.
     */
    private function paidFrom($accountId, string $purpose): Account
    {
        return $accountId
            ? $this->resolve('a:' . $accountId, fn () => Account::whereKey($accountId)
                ->where('is_parent', false)->where('status', 'active')->first() ?? $this->map->forGeneral($purpose))
            : $this->general($purpose);
    }

    /**
     * The payment method's account. A credit sale's paid part, an old sale
     * with no payment method, or a distributor settlement goes to the account
     * of a payment method of the same kind (cash when unsure).
     */
    private function saleMoneyAccount(Sale $sale): Account
    {
        $method = $sale->paymentMethodSetting;
        if ($method && $method->category !== 'credit') {
            return $this->resolve('pm:' . $method->id, fn () => $this->map->forPaymentMethod($method->id));
        }

        $kind = !$method && in_array($sale->payment_method, ['cash', 'mobile', 'bank'], true) ? $sale->payment_method : 'cash';
        $this->methods ??= PaymentMethod::orderBy('sort_order')->orderBy('id')->get();
        $fallback = $this->methods->firstWhere('category', $kind) ?? $this->methods->firstWhere('category', 'cash');

        return $fallback
            ? $this->resolve('pm:' . $fallback->id, fn () => $this->map->forPaymentMethod($fallback->id))
            : $this->general('suspense');
    }

    private function general(string $purpose): Account
    {
        return $this->resolve('g:' . $purpose, fn () => $this->map->forGeneral($purpose));
    }

    private function product(?int $categoryId, bool $wholesale, string $purpose): Account
    {
        return $this->resolve("p:{$categoryId}:" . (int) $wholesale . ":{$purpose}", fn () => $this->map->forProduct($categoryId, $wholesale, $purpose));
    }

    private function resolve(string $key, callable $lookup): Account
    {
        return $this->accounts[$key] ??= $lookup()
            ?? throw new RuntimeException('No account is mapped for this and there is no active Suspense account. Check Accounting › Account Mapping.');
    }

    /** Positive amount = debit, negative = credit. */
    private function line(Account $account, float $amount, string $memo): array
    {
        return ['account_id' => $account->id, 'amount' => round($amount, 2), 'memo' => $memo];
    }

    /** Net each account to one line, drop zeros. */
    private function merge(array $lines): array
    {
        $net = [];
        $memo = [];
        foreach ($lines as $line) {
            $net[$line['account_id']] = round(($net[$line['account_id']] ?? 0) + $line['amount'], 2);
            $memo[$line['account_id']] ??= $line['memo'];
        }

        $merged = [];
        foreach ($net as $accountId => $amount) {
            if (abs($amount) >= 0.01) {
                $merged[] = ['account_id' => $accountId, 'debit' => max($amount, 0), 'credit' => max(-$amount, 0), 'memo' => $memo[$accountId]];
            }
        }

        return $merged;
    }

    private function sameLines(JournalEntry $entry, array $lines): bool
    {
        $signature = fn ($rows) => collect($rows)
            ->map(fn ($row) => $row['account_id'] . '|' . number_format((float) $row['debit'], 2, '.', '') . '|' . number_format((float) $row['credit'], 2, '.', ''))
            ->sort()->values()->all();

        return $signature($entry->lines->map->only(['account_id', 'debit', 'credit'])) === $signature($lines);
    }

    /** Forget looked-up accounts (after the mapping changes). */
    public function fresh(): self
    {
        $this->accounts = [];
        $this->methods = null;

        return $this;
    }
}
