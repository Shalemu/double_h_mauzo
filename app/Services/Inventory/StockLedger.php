<?php

namespace App\Services\Inventory;

use App\Models\Products;
use App\Models\StockMovement;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

/**
 * Records every change in a product's stock in stock_movements.
 *
 * It listens to the Products model: whenever `quantity` changes (save,
 * increment, decrement, create) a movement is written with the balance
 * after it. What caused the change comes from the context the code around it
 * sets with StockLedger::during() — "Sale #12", "Purchase INV-5"... A change
 * made with no context (e.g. the quantity edited on the product form) is
 * recorded as an adjustment, so nothing is missed.
 *
 * Changes must go through the model (not Products::whereKey()->increment()),
 * or no event fires.
 */
class StockLedger
{
    /** @var array<int, array> stack of contexts */
    private static array $context = [];

    private static ?bool $ready = null;

    /**
     * Run $callback with this context on every stock change inside it:
     * ['type' => 'sale', 'reference' => 'Sale #12', 'source_type' => 'sale', 'source_id' => 12, 'note' => ...]
     */
    public static function during(array $context, callable $callback)
    {
        self::$context[] = $context;
        try {
            return $callback();
        } finally {
            array_pop(self::$context);
        }
    }

    public static function current(): ?array
    {
        return self::$context ? end(self::$context) : null;
    }

    /** Called once at boot. */
    public static function listen(): void
    {
        Products::created(function (Products $product) {
            $quantity = (float) $product->quantity;
            if ($quantity != 0) {
                self::record($product, $quantity, ['type' => 'opening', 'reference' => 'New product']);
            }
        });

        Products::updated(function (Products $product) {
            if (!$product->wasChanged('quantity')) {
                return;
            }
            $delta = (float) $product->quantity - (float) $product->getOriginal('quantity');
            if ($delta != 0) {
                self::record($product, $delta, ['type' => 'adjustment', 'reference' => 'Quantity changed on the product']);
            }
        });
    }

    private static function record(Products $product, float $delta, array $default): void
    {
        if (!(self::$ready ??= Schema::hasTable('stock_movements'))) {
            return;
        }

        $context = self::current() ?? $default;
        // The balance as stored now (another change may have happened since this model was loaded).
        $balance = (float) DB::table('products')->where('id', $product->id)->value('quantity');

        StockMovement::create([
            'product_id' => $product->id,
            'shop_id' => $product->shop_id,
            'moved_at' => now(),
            'type' => $context['type'] ?? 'adjustment',
            'quantity_in' => max($delta, 0),
            'quantity_out' => max(-$delta, 0),
            'balance_after' => $balance,
            'unit_cost' => $product->purchase_price,
            'reference' => $context['reference'] ?? null,
            'source_type' => $context['source_type'] ?? null,
            'source_id' => $context['source_id'] ?? null,
            'note' => $context['note'] ?? null,
            'user_id' => Auth::id(),
        ]);
    }
}
