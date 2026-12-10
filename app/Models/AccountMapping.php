<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

/**
 * One rule for the automatic postings: for this item (a payment method, retail
 * sales, a product category, supplier credit…) and this purpose (money
 * received, income, cost, stock…), use this account.
 */
class AccountMapping extends Model
{
    protected $fillable = ['item_type', 'item_id', 'purpose', 'account_id', 'updated_by'];

    public function account()
    {
        return $this->belongsTo(Account::class);
    }
}
