<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Sale extends Model
{
    use HasFactory;

protected $fillable = [
    'client_reference',
    'shop_id',
    'distribution_id',
    'staff_id',
    'admin_id',
    'customer_id',
    'bill_discount',
    'shipping',
    'total',
    'payment_method',
    'payment_type',
    'payment_method_id',
    'received_amount',
    'remaining_amount',
    'change_amount',
    'created_at',
];


public function staff()
{
    return $this->belongsTo(Staff::class)->withTrashed(); // keep history of removed staff
}

public function distribution()
{
    return $this->belongsTo(Distribution::class);
}

public function paymentMethodSetting()
{
    return $this->belongsTo(PaymentMethod::class, 'payment_method_id');
}

public function admin()
{
    return $this->belongsTo(Users::class, 'admin_id');
}

    public function items()
    {
        return $this->hasMany(SaleItem::class);
    }

    public function customer()
    {
        return $this->belongsTo(Customer::class);
    }

    public function shop()
    {
        return $this->belongsTo(Shops::class);
    }

    /**
     * What the customer actually paid for one unit of each item, keyed by sale
     * item id: the price less the item's own discount and its fair share of the
     * bill discount. This is the most a returned unit refunds. Shipping is not
     * refunded.
     *
     * Quantities are taken as originally sold (current + already returned), so
     * earlier returns don't change the price of the units that are left.
     */
    public function refundUnitPrices(): array
    {
        $items = $this->items()->get();
        $returned = SaleReturn::whereIn('sale_id', $items->pluck('id'))
            ->groupBy('sale_id')->selectRaw('sale_id, sum(quantity) as qty')->pluck('qty', 'sale_id');

        $lines = $items->mapWithKeys(function ($item) use ($returned) {
            $qty = (float) $item->quantity + (float) ($returned[$item->id] ?? 0);

            return [$item->id => ['qty' => $qty, 'net' => max(0, $qty * (float) $item->price - (float) $item->discount)]];
        });

        $subtotal = $lines->sum('net');
        $share = $subtotal > 0 ? max(0, 1 - (float) $this->bill_discount / $subtotal) : 1;

        return $lines->map(fn ($line) => $line['qty'] > 0 ? round($line['net'] / $line['qty'] * $share, 2) : 0.0)->all();
    }

    /**
     * Take a refund off the sale: the total (reports read it directly) and,
     * first of all, any unpaid balance. Refuses a refund larger than what is
     * left on the sale, so a return can never pay back more than was paid.
     */
    public function applyRefund(float $amount): void
    {
        if ($amount > (float) $this->total + 0.005) {
            throw \Illuminate\Validation\ValidationException::withMessages([
                'lines' => 'The refund (Tsh ' . number_format($amount, 2) . ') is more than what is left on sale #' . $this->id
                    . ' (Tsh ' . number_format((float) $this->total, 2) . ').',
            ]);
        }

        $this->total = max(0, (float) $this->total - $amount);
        $this->remaining_amount = max(0, (float) $this->remaining_amount - $amount);
        $this->save();
    }

}
