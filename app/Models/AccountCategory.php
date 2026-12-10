<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

/**
 * Top level of the chart of accounts: Assets, Liabilities, Equity, Income,
 * Expenses (the defaults, seeded by the migration) or one added later.
 */
class AccountCategory extends Model
{
    // Suggested account types per default category, offered in the account form.
    public const TYPE_SUGGESTIONS = [
        'Assets'      => ['Cash', 'Bank', 'Mobile Money', 'Accounts Receivable', 'Inventory', 'Prepayments', 'Fixed Asset', 'Accumulated Depreciation'],
        'Liabilities' => ['Accounts Payable', 'Accrued Expenses', 'Taxes Payable', 'Customer Deposits', 'Short-term Loan', 'Long-term Loan'],
        'Equity'      => ['Owner Capital', 'Retained Earnings', 'Drawings'],
        'Income'      => ['Operating Revenue', 'Other Income', 'Sales Returns', 'Discounts Given'],
        'Expenses'    => ['Cost of Sales', 'Operating Expense', 'Payroll', 'Utilities', 'Depreciation', 'Finance Cost', 'Other Expense'],
    ];

    // Colour and icon per default category, used across the chart's pages.
    public const THEMES = [
        'Assets'      => ['color' => '#2563eb', 'soft' => 'rgba(37,99,235,.10)',  'icon' => 'bi-safe2'],
        'Liabilities' => ['color' => '#d97706', 'soft' => 'rgba(217,119,6,.12)',  'icon' => 'bi-receipt-cutoff'],
        'Equity'      => ['color' => '#7c3aed', 'soft' => 'rgba(124,58,237,.10)', 'icon' => 'bi-pie-chart'],
        'Income'      => ['color' => '#059669', 'soft' => 'rgba(5,150,105,.10)',  'icon' => 'bi-graph-up-arrow'],
        'Expenses'    => ['color' => '#dc2626', 'soft' => 'rgba(220,38,38,.10)',  'icon' => 'bi-wallet2'],
    ];

    protected $fillable = [
        'code', 'name', 'normal_balance', 'description', 'is_default', 'status', 'created_by', 'updated_by',
    ];

    protected $casts = [
        'is_default' => 'boolean',
    ];

    public function accounts()
    {
        return $this->hasMany(Account::class);
    }

    public function typeSuggestions(): array
    {
        return self::TYPE_SUGGESTIONS[$this->name] ?? [];
    }

    /** ['color', 'soft', 'icon'] for this category (slate for added ones). */
    public function theme(): array
    {
        return self::THEMES[$this->name] ?? ['color' => '#475569', 'soft' => 'rgba(71,85,105,.10)', 'icon' => 'bi-folder2'];
    }
}
