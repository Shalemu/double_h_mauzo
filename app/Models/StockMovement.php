<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

/** One change in a product's stock, with the balance after it. See StockLedger. */
class StockMovement extends Model
{
    /** type => [label, icon, colour]. */
    public const TYPES = [
        'opening' => ['Opening stock', 'bi-flag', 'secondary'],
        'purchase' => ['Purchase received', 'bi-box-arrow-in-down', 'success'],
        'sale' => ['Sale', 'bi-cart3', 'primary'],
        'sale_return' => ['Sale return', 'bi-arrow-return-left', 'info'],
        'purchase_return' => ['Returned to supplier', 'bi-arrow-return-right', 'warning'],
        'transfer' => ['Stock transfer', 'bi-arrow-left-right', 'dark'],
        'trip' => ['Distribution trip', 'bi-truck', 'dark'],
        'import' => ['Excel import', 'bi-file-earmark-spreadsheet', 'secondary'],
        'adjustment' => ['Adjustment', 'bi-sliders', 'danger'],
    ];

    protected $fillable = [
        'product_id', 'shop_id', 'moved_at', 'type', 'quantity_in', 'quantity_out', 'balance_after',
        'unit_cost', 'reference', 'source_type', 'source_id', 'note', 'user_id', 'rebuilt',
    ];

    protected $casts = [
        'moved_at' => 'datetime',
        'quantity_in' => 'float',
        'quantity_out' => 'float',
        'balance_after' => 'float',
        'unit_cost' => 'float',
        'rebuilt' => 'boolean',
    ];

    public function product()
    {
        return $this->belongsTo(Products::class, 'product_id')->withTrashed();
    }

    public function shop()
    {
        return $this->belongsTo(Shops::class);
    }

    public function user()
    {
        return $this->belongsTo(Users::class, 'user_id')->withTrashed();
    }

    public function typeLabel(): string
    {
        return self::TYPES[$this->type][0] ?? ucwords(str_replace('_', ' ', $this->type));
    }

    /** Link to what caused it, when there is a page for it. */
    public function sourceUrl(): ?string
    {
        if (!$this->source_id) {
            return null;
        }

        return match ($this->source_type) {
            'sale' => route('admin.sales.show', $this->source_id),
            'purchase_invoice' => route('purchases.history', $this->source_id),
            'stock_transfer' => \Route::has('stock-transfers.show') ? route('stock-transfers.show', $this->source_id) : null,
            'distribution' => \Route::has('distributions.show') ? route('distributions.show', $this->source_id) : null,
            default => null,
        };
    }
}
