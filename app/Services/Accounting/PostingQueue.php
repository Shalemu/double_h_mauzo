<?php

namespace App\Services\Accounting;

use App\Models\CreditPayment;
use App\Models\Expenses;
use App\Models\PurchaseInvoice;
use App\Models\PurchaseItem;
use App\Models\PurchaseReturn;
use App\Models\Sale;
use App\Models\SaleItem;
use App\Models\SaleReturn;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Schema;
use Throwable;

/**
 * Collects the records touched during a request and posts each once when
 * the request is over. A sale is saved in several steps (the sale, then its
 * items), so posting at the end sees the finished record and posts it once.
 * A problem never reaches the user: it is logged, and "Post existing
 * records" on Posting Settings picks the record up later.
 */
class PostingQueue
{
    private static array $pending = [];
    private static bool $registered = false;

    /** Watch the records automatic posting follows. Called once at boot. */
    public static function listen(): void
    {
        $watch = function (string $model, string $source, callable $id) {
            foreach (['saved', 'deleted'] as $event) {
                $model::$event(fn ($record) => self::add($source, $id($record)));
            }
        };

        $watch(Sale::class, 'sales', fn ($sale) => $sale->id);
        $watch(SaleItem::class, 'sales', fn ($item) => $item->sale_id);
        $watch(SaleReturn::class, 'sales', fn ($return) => SaleItem::whereKey($return->sale_id)->value('sale_id'));
        $watch(PurchaseInvoice::class, 'purchases', fn ($invoice) => $invoice->id);
        $watch(PurchaseItem::class, 'purchases', fn ($item) => $item->purchase_invoice_id);
        $watch(PurchaseReturn::class, 'purchases', fn ($return) => PurchaseItem::whereKey($return->purchase_item_id)->value('purchase_invoice_id'));
        $watch(CreditPayment::class, 'supplier_payments', fn ($payment) => $payment->id);
        $watch(Expenses::class, 'expenses', fn ($expense) => $expense->id);
        $watch(\App\Models\FixedExpense::class, 'fixed_expenses', fn ($expense) => $expense->id);
    }

    public static function add(string $source, $id): void
    {
        if (!$id || !PostingSettings::active($source)) {
            return;
        }

        self::$pending[$source . '#' . $id] = [$source, (int) $id];

        if (!self::$registered) {
            self::$registered = true;
            app()->terminating(fn () => self::flush());
        }
    }

    public static function flush(): void
    {
        $pending = self::$pending;
        self::$pending = [];
        self::$registered = false;

        if (!$pending || !Schema::hasTable('journal_entries')) {
            return;
        }

        $posting = app(AutoPosting::class);
        foreach ($pending as [$source, $id]) {
            try {
                $posting->sync($source, $id);
            } catch (Throwable $exception) {
                Log::warning("Automatic posting: {$source} #{$id} could not be posted: " . $exception->getMessage());
            }
        }
    }
}
