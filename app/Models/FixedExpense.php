<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class FixedExpense extends Model
{
    use HasFactory;

    protected $fillable = [
        'shop_id',
        'title',
        'amount',
        'note',
        'paid_from_account_id',
    ];

    public function shop()
    {
        return $this->belongsTo(Shops::class);
    }

    /** The money account it was paid out of (cash, bank, mobile money...). */
    public function paidFrom()
    {
        return $this->belongsTo(Account::class, 'paid_from_account_id');
    }
}
