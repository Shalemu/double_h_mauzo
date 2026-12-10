<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\DB;

/**
 * Fills stock_movements from the history already in the database, for stock
 * that moved before the inventory ledger existed:
 *
 *  - sales (not trip sales, whose goods left with the trip), at the sale time
 *  - sale returns, purchases received, returns to the supplier
 *  - stock transfers (out of one shop, into the other)
 *  - distribution trips (out when issued, back in when settled)
 *
 * Each product's opening stock is what makes the movements end at the
 * quantity it has today: opening = current quantity − (all in − all out).
 * Rows made here are marked rebuilt = 1.
 */
class RebuildStockLedger extends Command
{
    protected $signature = 'inventory:rebuild-ledger
        {--fresh : Delete the movements already recorded and rebuild everything}';

    protected $description = 'Build the inventory ledger (stock movements) from past sales, purchases, returns, transfers and trips';

    /** Same moment: stock comes in before it goes out. */
    private const ORDER = ['opening' => 0, 'purchase' => 1, 'transfer_in' => 2, 'sale_return' => 3, 'trip_in' => 4, 'sale' => 5, 'trip' => 6, 'transfer' => 7, 'purchase_return' => 8];

    public function handle(): int
    {
        if (DB::table('stock_movements')->exists()) {
            if (!$this->option('fresh')) {
                $this->error('The ledger already has movements. Use --fresh to delete them and rebuild from history.');
                return self::FAILURE;
            }
        }

        $events = collect()
            ->merge($this->sales())
            ->merge($this->saleReturns())
            ->merge($this->purchases())
            ->merge($this->purchaseReturns())
            ->merge($this->transfers())
            ->merge($this->trips())
            ->groupBy('product_id');

        $products = DB::table('products')->get(['id', 'shop_id', 'quantity', 'purchase_price', 'created_at'])->keyBy('id');
        $rows = [];
        $now = now();
        $negative = 0;

        foreach ($products as $product) {
            $list = ($events[$product->id] ?? collect())
                ->sortBy(fn ($e) => [$e['moved_at']->timestamp, self::ORDER[$e['order']] ?? 9])
                ->values();

            $net = $list->sum(fn ($e) => $e['in'] - $e['out']);
            $opening = (float) $product->quantity - $net;
            $openingAt = Carbon::parse($product->created_at ?? $now);
            if ($list->isNotEmpty() && $list[0]['moved_at']->lte($openingAt)) {
                $openingAt = $list[0]['moved_at']->copy()->subSecond();
            }

            if ($opening != 0) {
                $negative += $opening < 0 ? 1 : 0;
                $list->prepend([
                    'moved_at' => $openingAt, 'type' => 'opening', 'order' => 'opening',
                    'in' => max($opening, 0), 'out' => max(-$opening, 0),
                    'reference' => 'First recorded stock', 'source_type' => null, 'source_id' => null, 'user_id' => null,
                    'note' => $opening < 0 ? 'Recorded movements are more than the stock: check this product.' : null,
                ]);
            }

            $balance = 0;
            foreach ($list as $e) {
                $balance += $e['in'] - $e['out'];
                $rows[] = [
                    'product_id' => $product->id,
                    'shop_id' => $product->shop_id,
                    'moved_at' => $e['moved_at']->format('Y-m-d H:i:s'),
                    'type' => $e['type'],
                    'quantity_in' => $e['in'],
                    'quantity_out' => $e['out'],
                    'balance_after' => $balance,
                    'unit_cost' => $product->purchase_price,
                    'reference' => $e['reference'],
                    'source_type' => $e['source_type'],
                    'source_id' => $e['source_id'],
                    'note' => $e['note'] ?? null,
                    'user_id' => $e['user_id'],
                    'rebuilt' => 1,
                    'created_at' => $now,
                    'updated_at' => $now,
                ];
            }
        }

        DB::transaction(function () use ($rows) {
            if ($this->option('fresh')) {
                DB::table('stock_movements')->delete();
            }
            foreach (array_chunk($rows, 500) as $chunk) {
                DB::table('stock_movements')->insert($chunk);
            }
        });

        $this->info(count($rows) . ' movements written for ' . $products->count() . ' products.');
        if ($negative) {
            $this->warn("{$negative} product(s) have more recorded movements than stock: their opening is negative. Check them on the stock card.");
        }

        return self::SUCCESS;
    }

    private function event($productId, $at, string $type, float $in, float $out, string $reference, ?string $sourceType, $sourceId, $userId = null, ?string $order = null): array
    {
        return [
            'product_id' => $productId, 'moved_at' => Carbon::parse($at), 'type' => $type, 'order' => $order ?? $type,
            'in' => $in, 'out' => $out, 'reference' => $reference,
            'source_type' => $sourceType, 'source_id' => $sourceId, 'user_id' => $userId,
        ];
    }

    private function sales(): array
    {
        // A line's quantity is what is left after returns; the sale took the original amount.
        $returned = DB::table('sale_returns')->selectRaw('sale_id, SUM(quantity) q')->groupBy('sale_id')->pluck('q', 'sale_id');

        return DB::table('sale_items')
            ->join('sales', 'sales.id', '=', 'sale_items.sale_id')
            ->whereNull('sales.distribution_id')
            ->get(['sale_items.id', 'sale_items.product_id', 'sale_items.quantity', 'sales.id as sale_id', 'sales.created_at', 'sales.staff_id', 'sales.admin_id'])
            ->map(fn ($r) => $this->event(
                $r->product_id, $r->created_at, 'sale', 0, (float) $r->quantity + (float) ($returned[$r->id] ?? 0),
                'Sale #' . $r->sale_id, 'sale', $r->sale_id, $r->staff_id ?: $r->admin_id
            ))
            ->filter(fn ($e) => $e['out'] > 0)
            ->all();
    }

    private function saleReturns(): array
    {
        // sale_returns.sale_id holds the sale line (sale_items.id).
        return DB::table('sale_returns')
            ->leftJoin('sale_items', 'sale_items.id', '=', 'sale_returns.sale_id')
            ->leftJoin('sales', 'sales.id', '=', 'sale_items.sale_id')
            ->whereNull('sales.distribution_id')
            ->get(['sale_returns.product_id', 'sale_returns.quantity', 'sale_returns.returned_at', 'sale_returns.created_at', 'sale_returns.reason', 'sale_returns.processed_by', 'sale_items.sale_id'])
            ->map(fn ($r) => $this->event(
                $r->product_id, $r->returned_at ?? $r->created_at, 'sale_return', (float) $r->quantity, 0,
                $r->sale_id ? 'Return on sale #' . $r->sale_id : 'Sale return', $r->sale_id ? 'sale' : null, $r->sale_id, $r->processed_by
            ) + ['note' => $r->reason])
            ->all();
    }

    private function purchases(): array
    {
        $returned = DB::table('purchase_returns')->selectRaw('purchase_item_id, SUM(quantity) q')->groupBy('purchase_item_id')->pluck('q', 'purchase_item_id');

        return DB::table('purchase_items')
            ->join('purchase_invoices', 'purchase_invoices.id', '=', 'purchase_items.purchase_invoice_id')
            ->where('purchase_invoices.status', 'received')
            ->get(['purchase_items.id', 'purchase_items.product_id', 'purchase_items.quantity', 'purchase_invoices.id as invoice_id', 'purchase_invoices.invoice_number', 'purchase_invoices.received_at', 'purchase_invoices.purchased_at', 'purchase_invoices.created_at', 'purchase_invoices.received_by'])
            ->map(fn ($r) => $this->event(
                $r->product_id, $r->received_at ?? $r->purchased_at ?? $r->created_at, 'purchase', (float) $r->quantity + (float) ($returned[$r->id] ?? 0), 0,
                'Purchase ' . ($r->invoice_number ?: '#' . $r->invoice_id), 'purchase_invoice', $r->invoice_id, $r->received_by
            ))
            ->filter(fn ($e) => $e['in'] > 0)
            ->all();
    }

    private function purchaseReturns(): array
    {
        return DB::table('purchase_returns')
            ->leftJoin('purchase_items', 'purchase_items.id', '=', 'purchase_returns.purchase_item_id')
            ->leftJoin('purchase_invoices', 'purchase_invoices.id', '=', 'purchase_items.purchase_invoice_id')
            ->get(['purchase_returns.product_id', 'purchase_returns.quantity', 'purchase_returns.returned_at', 'purchase_returns.created_at', 'purchase_returns.reason', 'purchase_returns.processed_by', 'purchase_invoices.id as invoice_id', 'purchase_invoices.invoice_number'])
            ->map(fn ($r) => $this->event(
                $r->product_id, $r->returned_at ?? $r->created_at, 'purchase_return', 0, (float) $r->quantity,
                'Returned to supplier · ' . ($r->invoice_number ?: '#' . $r->invoice_id), $r->invoice_id ? 'purchase_invoice' : null, $r->invoice_id, $r->processed_by
            ) + ['note' => $r->reason])
            ->all();
    }

    private function transfers(): array
    {
        $shops = DB::table('shops')->pluck('name', 'id');
        $events = [];

        $items = DB::table('stock_transfer_items')
            ->join('stock_transfers', 'stock_transfers.id', '=', 'stock_transfer_items.stock_transfer_id')
            ->get(['stock_transfer_items.from_product_id', 'stock_transfer_items.to_product_id', 'stock_transfer_items.quantity', 'stock_transfers.id', 'stock_transfers.from_shop_id', 'stock_transfers.to_shop_id', 'stock_transfers.transferred_by', 'stock_transfers.created_at']);

        foreach ($items as $r) {
            if ($r->from_product_id) {
                $events[] = $this->event($r->from_product_id, $r->created_at, 'transfer', 0, (float) $r->quantity,
                    'Transfer #' . $r->id . ' to ' . ($shops[$r->to_shop_id] ?? 'another shop'), 'stock_transfer', $r->id, $r->transferred_by);
            }
            if ($r->to_product_id) {
                $events[] = $this->event($r->to_product_id, $r->created_at, 'transfer', (float) $r->quantity, 0,
                    'Transfer #' . $r->id . ' from ' . ($shops[$r->from_shop_id] ?? 'another shop'), 'stock_transfer', $r->id, $r->transferred_by, 'transfer_in');
            }
        }

        return $events;
    }

    private function trips(): array
    {
        $events = [];

        $items = DB::table('distribution_items')
            ->join('distributions', 'distributions.id', '=', 'distribution_items.distribution_id')
            ->whereNotNull('distribution_items.product_id')
            ->get(['distribution_items.product_id', 'distribution_items.quantity_taken', 'distribution_items.quantity_returned', 'distributions.id', 'distributions.issued_by', 'distributions.settled_by', 'distributions.settled_at', 'distributions.created_at']);

        foreach ($items as $r) {
            if ((float) $r->quantity_taken > 0) {
                $events[] = $this->event($r->product_id, $r->created_at, 'trip', 0, (float) $r->quantity_taken,
                    'Trip #' . $r->id . ' issued', 'distribution', $r->id, $r->issued_by);
            }
            if ($r->settled_at && (float) $r->quantity_returned > 0) {
                $events[] = $this->event($r->product_id, $r->settled_at, 'trip', (float) $r->quantity_returned, 0,
                    'Trip #' . $r->id . ' returned', 'distribution', $r->id, $r->settled_by, 'trip_in');
            }
        }

        return $events;
    }
}
