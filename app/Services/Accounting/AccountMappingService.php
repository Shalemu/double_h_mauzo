<?php

namespace App\Services\Accounting;

use App\Models\Account;
use App\Models\AccountMapping;
use App\Models\PaymentMethod;
use App\Models\ProductCategory;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

/**
 * Account mapping: for every thing the system records money for, which
 * account the automatic postings use. The resolve* methods are what the
 * postings call; each falls back to the Suspense account when nothing is mapped.
 */
class AccountMappingService
{
    // What an account is used for: its label on the page and the category its
    // account must be in. An account in a category the business added counts
    // when that category has the same normal balance (e.g. its own "Cost of Sales").
    public const PURPOSES = [
        'receipt'          => ['label' => 'Money received into',  'category' => 'Assets'],
        'income'           => ['label' => 'Income',               'category' => 'Income'],
        'cost'             => ['label' => 'Cost of goods sold',   'category' => 'Expenses'],
        'inventory'        => ['label' => 'Stock',                'category' => 'Assets'],
        'receivable'       => ['label' => 'Account',              'category' => 'Assets'],
        'sales_returns'    => ['label' => 'Account',              'category' => 'Income'],
        'discount'         => ['label' => 'Account',              'category' => 'Income'],
        'shipping'         => ['label' => 'Account',              'category' => 'Income'],
        'payable'          => ['label' => 'Account',              'category' => 'Liabilities'],
        'purchase_payment' => ['label' => 'Account',              'category' => 'Assets'],
        'stock_loss'       => ['label' => 'Account',              'category' => 'Expenses'],
        'shop_expense'     => ['label' => 'Account',              'category' => 'Expenses'],
        'fixed_expense'    => ['label' => 'Account',              'category' => 'Expenses'],
        'wages'            => ['label' => 'Account',              'category' => 'Expenses'],
        'expense_payment'  => ['label' => 'Account',              'category' => 'Assets'],
        'opening_equity'   => ['label' => 'Account',              'category' => 'Equity'],
        'suspense'         => ['label' => 'Account',              'category' => 'Liabilities'],
    ];

    private const NORMAL_BALANCE = [
        'Assets' => 'debit', 'Expenses' => 'debit', 'Liabilities' => 'credit', 'Equity' => 'credit', 'Income' => 'credit',
    ];

    // The suggested account (by code) for each fixed item: [type, id, purpose] => code.
    private const SUGGESTED = [
        ['sale_default', 0, 'income', '4101'], ['sale_default', 0, 'cost', '5101'], ['sale_default', 0, 'inventory', '1130'],
        ['sale_default', 1, 'income', '4102'], ['sale_default', 1, 'cost', '5101'], ['sale_default', 1, 'inventory', '1130'],
        ['general', 0, 'receivable', '1120'], ['general', 0, 'sales_returns', '4103'], ['general', 0, 'discount', '4104'],
        ['general', 0, 'shipping', '4201'], ['general', 0, 'payable', '2101'], ['general', 0, 'purchase_payment', '1111'],
        ['general', 0, 'stock_loss', '5102'], ['general', 0, 'shop_expense', '5201'], ['general', 0, 'fixed_expense', '5202'],
        ['general', 0, 'wages', '5203'], ['general', 0, 'expense_payment', '1111'], ['general', 0, 'opening_equity', '3104'],
        ['general', 0, 'suspense', '2901'],
    ];

    /**
     * Whether an account (category loaded) may be mapped for a purpose:
     * child accounts only, and of the right kind (income boxes take income
     * accounts, money boxes asset accounts…).
     */
    public function allows(string $purpose, Account $account): bool
    {
        $rule = self::PURPOSES[$purpose] ?? null;
        $category = $account->category;
        if (!$rule || !$category || $account->is_parent) {
            return false;
        }
        if ($category->is_default) {
            return $category->name === $rule['category'];
        }

        return $category->normal_balance === self::NORMAL_BALANCE[$rule['category']]
            && in_array($rule['category'], ['Income', 'Expenses'], true);
    }

    /**
     * Everything to map, one section per tab. An item is
     * ['type', 'id', 'name', 'note', 'purposes', 'icon'].
     */
    public function sections(): array
    {
        $item = fn ($type, $id, $name, $note, array $purposes, $icon = null) => compact('type', 'id', 'name', 'note', 'purposes', 'icon');
        $general = fn ($purpose, $name, $note, $icon) => $item('general', 0, $name, $note, [$purpose], $icon);
        $methodIcon = ['cash' => 'bi-cash-stack', 'mobile' => 'bi-phone', 'bank' => 'bi-bank', 'credit' => 'bi-person-lines-fill'];

        return [
            'payments' => [
                'title' => 'Payment Methods', 'icon' => 'bi-wallet2',
                'description' => 'The account each payment method’s money goes into when a sale is paid.',
                'columns' => ['receipt'],
                'items' => PaymentMethod::ordered()->get()->map(fn ($m) => $item(
                    'payment_method', $m->id, $m->name,
                    $m->categoryLabel() . ($m->is_active ? '' : ' · Inactive'),
                    ['receipt'], $methodIcon[$m->category] ?? 'bi-wallet2'
                ))->all(),
            ],
            'sales' => [
                'title' => 'Sales', 'icon' => 'bi-cart3',
                'description' => 'Income, cost of goods sold and stock accounts for retail and wholesale sales. A product category can have its own accounts below.',
                'columns' => ['income', 'cost', 'inventory'],
                'items' => [
                    $item('sale_default', 0, 'Retail sales', 'Every product sold at retail price, unless its category has its own accounts', ['income', 'cost', 'inventory'], 'bi-bag'),
                    $item('sale_default', 1, 'Wholesale sales', 'Every product sold at wholesale price, unless its category has its own accounts', ['income', 'cost', 'inventory'], 'bi-boxes'),
                ],
            ],
            'customers' => [
                'title' => 'Customers & Returns', 'icon' => 'bi-people',
                'description' => 'Customer credit, returned sales, discounts and delivery charges.',
                'columns' => ['account'],
                'items' => [
                    $general('receivable', 'Customer credit (debtors)', 'Sales on credit, until the customer pays', 'bi-person-lines-fill'),
                    $general('sales_returns', 'Sales returns', 'Goods customers bring back', 'bi-arrow-return-left'),
                    $general('discount', 'Discounts given', 'Bill discounts at the POS', 'bi-percent'),
                    $general('shipping', 'Delivery & shipping charges', 'Shipping added to a sale', 'bi-truck'),
                ],
            ],
            'purchases' => [
                'title' => 'Purchases & Stock', 'icon' => 'bi-box-seam',
                'description' => 'Supplier credit, how purchases are paid, and stock losses.',
                'columns' => ['account'],
                'items' => [
                    $general('payable', 'Supplier credit (creditors)', 'Goods received but not yet paid for', 'bi-receipt-cutoff'),
                    $general('purchase_payment', 'Purchases are paid from', 'Money account a purchase is paid out of', 'bi-cash-coin'),
                    $general('stock_loss', 'Stock losses & write-offs', 'Expired, damaged or missing stock', 'bi-exclamation-triangle'),
                ],
            ],
            'expenses' => [
                'title' => 'Expenses', 'icon' => 'bi-receipt',
                'description' => 'Where shop expenses, fixed expenses and wages are recorded, and what pays them.',
                'columns' => ['account'],
                'items' => [
                    $general('shop_expense', 'Shop expenses', 'Day-to-day expenses recorded by shops', 'bi-wallet2'),
                    $general('fixed_expense', 'Fixed expenses', 'Rent, bills and other regular costs', 'bi-calendar2-check'),
                    $general('wages', 'Wages & salaries', 'Staff wages', 'bi-people'),
                    $general('expense_payment', 'Expenses are paid from', 'Money account an expense is paid out of', 'bi-cash-coin'),
                ],
            ],
            'other' => [
                'title' => 'Opening & Suspense', 'icon' => 'bi-sliders',
                'description' => 'The balancing account for opening balances, and where anything not mapped yet lands.',
                'columns' => ['account'],
                'items' => [
                    $general('opening_equity', 'Opening balances', 'Balances entered when starting the books', 'bi-flag'),
                    $general('suspense', 'Suspense (not mapped yet)', 'Used when something has no mapping', 'bi-question-circle'),
                ],
            ],
        ];
    }

    /** Saved mappings, keyed "type:id:purpose" => account id. */
    public function mappings(): Collection
    {
        return AccountMapping::all()->mapWithKeys(fn ($m) => [self::key($m->item_type, $m->item_id, $m->purpose) => $m->account_id]);
    }

    /** Product categories that have accounts of their own, with those accounts. */
    public function categoryOverrides(): Collection
    {
        $ids = AccountMapping::where('item_type', 'product_category')->distinct()->pluck('item_id');

        return ProductCategory::whereIn('id', $ids)->orderBy('name')->get();
    }

    public static function key(string $type, int $id, string $purpose): string
    {
        return "{$type}:{$id}:{$purpose}";
    }

    /**
     * Save the page: $input[type][id][purpose] = account id, or empty to
     * clear it. Returns the number of changes.
     */
    public function save(array $input): int
    {
        $accountIds = collect($input)->flatten()->filter()->map(fn ($id) => (int) $id)->unique();
        $accounts = Account::with('category')->whereIn('id', $accountIds)->get()->keyBy('id');

        if ($accountIds->diff($accounts->keys())->isNotEmpty()) {
            throw ValidationException::withMessages(['mappings' => 'One of the chosen accounts no longer exists. Reload the page and try again.']);
        }

        // Each box takes only child accounts of its kind.
        foreach ($input as $type => $items) {
            foreach ((array) $items as $purposes) {
                foreach ((array) $purposes as $purpose => $accountId) {
                    if (!$accountId || !isset(self::PURPOSES[$purpose])) {
                        continue;
                    }
                    $account = $accounts[(int) $accountId];
                    if (!$this->allows($purpose, $account)) {
                        $needs = self::PURPOSES[$purpose]['category'];
                        throw ValidationException::withMessages(['mappings' => $account->is_parent
                            ? "{$account->code} {$account->name} is a parent account: choose one of the accounts under it."
                            : "{$account->code} {$account->name} is in {$account->category?->name}: this box needs an account in {$needs}."]);
                    }
                }
            }
        }

        $changed = 0;
        DB::transaction(function () use ($input, &$changed) {
            foreach ($input as $type => $items) {
                if (!in_array($type, ['payment_method', 'sale_default', 'product_category', 'general'], true)) {
                    continue;
                }
                foreach ((array) $items as $id => $purposes) {
                    if ($type === 'product_category' && !ProductCategory::whereKey((int) $id)->exists()) {
                        continue;
                    }
                    foreach ((array) $purposes as $purpose => $accountId) {
                        if (!isset(self::PURPOSES[$purpose])) {
                            continue;
                        }
                        $keys = ['item_type' => $type, 'item_id' => (int) $id, 'purpose' => $purpose];
                        $existing = AccountMapping::where($keys)->first();

                        if (!$accountId) {
                            if ($existing) {
                                $existing->delete();
                                $changed++;
                            }
                            continue;
                        }
                        if (!$existing || (int) $existing->account_id !== (int) $accountId) {
                            AccountMapping::updateOrCreate($keys, ['account_id' => (int) $accountId, 'updated_by' => Auth::id()]);
                            $changed++;
                        }
                    }
                }
            }
        });

        return $changed;
    }

    /*
    |--------------------------------------------------------------------------
    | Suggested mapping
    |--------------------------------------------------------------------------
    */

    /**
     * Fill every empty box with the suggested account, when that account
     * exists and suits the box. Nothing already mapped is changed.
     * Returns the number of boxes filled.
     */
    public function applySuggested(): int
    {
        $accounts = Account::with('category')->where('is_parent', false)->get();
        $byCode = $accounts->keyBy('code');
        $existing = $this->mappings();
        $filled = 0;

        $set = function (string $type, int $id, string $purpose, ?Account $account) use ($existing, &$filled) {
            if (!$account || $existing->has(self::key($type, $id, $purpose)) || !$this->allows($purpose, $account)) {
                return;
            }
            AccountMapping::create(['item_type' => $type, 'item_id' => $id, 'purpose' => $purpose, 'account_id' => $account->id, 'updated_by' => Auth::id()]);
            $filled++;
        };

        foreach (self::SUGGESTED as [$type, $id, $purpose, $code]) {
            $set($type, $id, $purpose, $byCode[$code] ?? null);
        }

        foreach (PaymentMethod::all() as $method) {
            $set('payment_method', $method->id, 'receipt', $this->suggestForMethod($method, $accounts, $byCode));
        }

        return $filled;
    }

    /**
     * The asset account named like the payment method ("M-Pesa" → 1113-01
     * M-Pesa, "Mixx by Yas" → Tigo Pesa, "CRDB" → CRDB Bank), else by its
     * kind: cash → Cash in Hand, credit → Accounts Receivable.
     */
    private function suggestForMethod(PaymentMethod $method, Collection $accounts, Collection $byCode): ?Account
    {
        $normalize = fn ($s) => preg_replace('/[^a-z0-9]/', '', mb_strtolower((string) $s));
        $aliases = ['mixxbyyas' => 'tigopesa', 'mixx' => 'tigopesa', 'yas' => 'tigopesa', 'tigo' => 'tigopesa', 'mpesa' => 'mpesa'];
        $name = $normalize($method->name);
        $name = $aliases[$name] ?? $name;

        if (in_array($method->category, ['mobile', 'bank'], true) && $name !== '') {
            $match = $accounts->first(function ($a) use ($normalize, $name) {
                return $a->category?->name === 'Assets'
                    && ($normalize($a->name) === $name || str_starts_with($normalize($a->name), $name));
            });
            if ($match) {
                return $match;
            }
        }

        return match ($method->category) {
            'cash' => $byCode['1111'] ?? null,
            'credit' => $byCode['1120'] ?? null,
            default => null,
        };
    }

    /*
    |--------------------------------------------------------------------------
    | Looking up an account (what the automatic postings call)
    |--------------------------------------------------------------------------
    */

    // The account a payment method's money goes into.
    public function forPaymentMethod(int $paymentMethodId): ?Account
    {
        return $this->firstMapped([['payment_method', $paymentMethodId, 'receipt']]);
    }

    /**
     * Income / cost / inventory for a sold product: its category's own
     * account, else the retail or wholesale default.
     */
    public function forProduct(?int $categoryId, bool $wholesale, string $purpose): ?Account
    {
        return $this->firstMapped(array_filter([
            $categoryId ? ['product_category', $categoryId, $purpose] : null,
            ['sale_default', $wholesale ? 1 : 0, $purpose],
        ]));
    }

    // One of the general accounts: receivable, payable, wages, suspense…
    public function forGeneral(string $purpose): ?Account
    {
        return $this->firstMapped([['general', 0, $purpose]]);
    }

    // The first candidate mapped to an active child account, else Suspense.
    private function firstMapped(array $candidates): ?Account
    {
        $candidates[] = ['general', 0, 'suspense'];

        foreach ($candidates as [$type, $id, $purpose]) {
            $account = AccountMapping::with('account')
                ->where(['item_type' => $type, 'item_id' => $id, 'purpose' => $purpose])
                ->first()?->account;
            if ($account && $account->isActive() && !$account->is_parent) {
                return $account;
            }
        }

        return null;
    }
}
