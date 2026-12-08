<?php

namespace App\Models;

use App\Enums\ShopType;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Carbon\Carbon;

class Shops extends Model
{
    use HasFactory;

    protected $fillable = [
        'name',
        'type',
        'location',
        'status',
        'capital',
        'admin_id',
        'user_id',
    ];

    public function isSuspended(): bool
    {
        return $this->status === 'suspended';
    }

    // A store (warehouse) holds stock but never sells at the POS.
    public function isStore(): bool
    {
        return $this->type === ShopType::Store->value;
    }

    public function scopeSellingShops($query)
    {
        return $query->where('type', '!=', ShopType::Store->value);
    }

    public function scopeStores($query)
    {
        return $query->where('type', ShopType::Store->value);
    }

    // Only the shops this person may work in (Users::accessibleShopIds()).
    public function scopeAccessibleBy($query, $user)
    {
        $ids = $user?->accessibleShopIds();

        return $ids === null ? $query : $query->whereIn($this->qualifyColumn('id'), $ids);
    }

    // Name with a "(Store)" tag, for pickers that list shops and stores together.
    public function getLabelAttribute(): string
    {
        return $this->name . ($this->isStore() ? ' (Store)' : '');
    }

    /*
    |--------------------------------------------------------------------------
    | RELATIONSHIPS
    |--------------------------------------------------------------------------
    */

    // Staff
    public function staff()
    {
        return $this->hasMany(Staff::class, 'shop_id');
    }

    // Distributor trips taken out of this store
    public function distributions()
    {
        return $this->hasMany(Distribution::class, 'store_id');
    }

    // Products
    public function products()
    {
        return $this->hasMany(Products::class, 'shop_id');
    }

    // Sales — direct by shop_id (sales can be rung up by staff or, since
    // admins can sell too, directly by an admin with no staff row at all).
    public function sales()
    {
        return $this->hasMany(Sale::class, 'shop_id');
    }

    // Operating Expenses
    public function expenses()
    {
        return $this->hasMany(Expenses::class, 'shop_id');
    }

    // Fixed Expenses
    public function fixedExpenses()
    {
        return $this->hasMany(FixedExpense::class, 'shop_id');
    }

    // Purchase invoices
    public function invoices()
    {
        return $this->hasMany(PurchaseInvoice::class, 'shop_id');
    }

    // Purchase items through invoices
    public function purchaseItems()
    {
        return $this->hasManyThrough(
            PurchaseItem::class,
            PurchaseInvoice::class,
            'shop_id',             // Foreign key on PurchaseInvoice
            'purchase_invoice_id', // Foreign key on PurchaseItem
            'id',                  // Local key on Shops
            'id'                   // Local key on PurchaseInvoice
        )->where('purchase_invoices.status', PurchaseInvoice::RECEIVED); // Pending orders aren't purchases yet
    }

    // Credit payments through invoices
    public function creditPayments()
    {
        return $this->hasManyThrough(
            CreditPayment::class,
            PurchaseInvoice::class,
            'shop_id',             // Foreign key on PurchaseInvoice
            'purchase_invoice_id', // Foreign key on CreditPayment
            'id',                  // Local key on Shops
            'id'                   // Local key on PurchaseInvoice
        );
    }

    /*
    |--------------------------------------------------------------------------
    | COMPUTED ATTRIBUTES
    |--------------------------------------------------------------------------
    */

    // Stock value (capital in products) — aggregated in SQL so a shop with
    // tens of thousands of products doesn't hydrate every row into memory.
    public function getStockValueAttribute()
    {
        return (float) $this->products()
            ->selectRaw('SUM(quantity * purchase_price) as total')
            ->value('total');
    }

    // Calculated capital = initial capital + sales - expenses - purchases
    public function getCalculatedCapitalAttribute()
    {
        $totalSales = $this->sales()->sum('total');
        $totalExpenses = $this->expenses()->sum('amount') + $this->fixedExpenses()->sum('amount');
        $totalPurchasePaid = $this->invoices()->sum('amount_paid');

        return ($this->capital ?? 0) + $totalSales - $totalExpenses - $totalPurchasePaid;
    }

    // Total credit remaining
    public function getTotalCreditAttribute()
    {
        return $this->invoices()
            ->where('payment_type', 'credit')
            ->sum('remaining_amount');
    }

    // Daily credit
    public function getDailyCreditAttribute()
    {
        return $this->invoices()
            ->where('payment_type', 'credit')
            ->whereDate('purchased_at', Carbon::today())
            ->sum('remaining_amount');
    }

    // Monthly credit
    public function getMonthlyCreditAttribute()
    {
        return $this->invoices()
            ->where('payment_type', 'credit')
            ->whereMonth('purchased_at', Carbon::now()->month)
            ->whereYear('purchased_at', Carbon::now()->year)
            ->sum('remaining_amount');
    }

    // Total wages
    public function getTotalWagesAttribute()
    {
        return $this->staff->sum('wages');
    }

    // Total employees
    public function getTotalEmployeesAttribute()
    {
        return $this->staff->count();
    }

    /*
    |--------------------------------------------------------------------------
    | PROFIT CALCULATIONS
    |--------------------------------------------------------------------------
    */

    // Total operating expenses
    public function getTotalOperatingExpensesAttribute()
    {
        return $this->expenses->sum('amount');
    }

    // Total fixed expenses
    public function getTotalFixedExpensesAttribute()
    {
        return $this->fixedExpenses->sum('amount');
    }

    // Total combined expenses
    public function getTotalExpensesAttribute()
    {
        return $this->total_operating_expenses + $this->total_fixed_expenses;
    }

    // Total cost of goods sold (COGS)
    public function getTotalCostOfGoodsSoldAttribute()
    {
        return $this->sales->sum(function ($sale) {
            return $sale->items->sum(fn($item) =>
                ($item->purchase_price ?? 0) * ($item->quantity ?? 0)
            );
        });
    }

    // Net Profit
    public function getProfitAttribute()
    {
        $sales = $this->sales->sum('total');

        return $sales - (
            $this->total_cost_of_goods_sold +
            $this->total_expenses +
            $this->total_wages
        );
    }

    /*
    |--------------------------------------------------------------------------
    | FILTERED REPORTS
    |--------------------------------------------------------------------------
    */

    // Sales Today
    public function salesToday()
    {
        return $this->sales()
            ->whereDate('sales.created_at', Carbon::today());
    }

    // Expenses Today
    public function expensesToday()
    {
        return $this->expenses()
            ->whereDate('expenses.created_at', Carbon::today());
    }

    // Fixed Expenses Today
    public function fixedExpensesToday()
    {
        return $this->fixedExpenses()
            ->whereDate('created_at', Carbon::today());
    }

    // Combined Expenses Today
    public function totalExpensesToday()
    {
        return $this->expensesToday()->sum('amount')
            + $this->fixedExpensesToday()->sum('amount');
    }

    // Sales This Month
    public function salesThisMonth()
    {
        return $this->sales()
            ->whereMonth('sales.created_at', Carbon::now()->month)
            ->whereYear('sales.created_at', Carbon::now()->year);
    }

    // Expenses This Month
    public function expensesThisMonth()
    {
        return $this->expenses()
            ->whereMonth('expenses.created_at', Carbon::now()->month)
            ->whereYear('expenses.created_at', Carbon::now()->year);
    }

    // Fixed Expenses This Month
    public function fixedExpensesThisMonth()
    {
        return $this->fixedExpenses()
            ->whereMonth('created_at', Carbon::now()->month)
            ->whereYear('created_at', Carbon::now()->year);
    }

    // Combined Expenses This Month
    public function totalExpensesThisMonth()
    {
        return $this->expensesThisMonth()->sum('amount')
            + $this->fixedExpensesThisMonth()->sum('amount');
    }



    /*
    |--------------------------------------------------------------------------
    | SCOPES & GROUPED DATA
    |--------------------------------------------------------------------------
    */

    // Grouped invoices by date (for dashboard)
    public function creditInvoicesByDate()
    {
        return $this->invoices()
            ->where('payment_type', 'credit')
            ->get()
            ->groupBy(fn($invoice) => $invoice->purchased_at->format('Y-m-d'));
    }

    public function orders()
{
    return $this->hasManyThrough(
        Order::class,  
        Staff::class,   
        'shop_id',      
        'staff_id',     
        'id',          
        'id'           
    );
}
    public function purchases()
    {
        return $this->hasMany(PurchaseInvoice::class, 'shop_id');
    }

        //feedback
public function feedbacks()
{
    return $this->hasMany(\App\Models\Feedback::class, 'shop_id');
}
    
}