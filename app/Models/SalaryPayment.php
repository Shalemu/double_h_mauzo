<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Carbon;

/**
 * A staff member's salary for one month. Entered as pending, then approved
 * (posted to the ledger: wages expense, paid from a money account),
 * rejected, or, once approved, cancelled (the posting is reversed).
 */
class SalaryPayment extends Model
{
    public const PENDING = 'pending';
    public const APPROVED = 'approved';
    public const REJECTED = 'rejected';
    public const CANCELLED = 'cancelled';

    /** Journal entry source type. */
    public const SOURCE = 'salary';

    protected $fillable = [
        'staff_id', 'shop_id', 'period', 'amount', 'paid_from_account_id', 'note',
        'status', 'status_reason', 'created_by', 'approved_by', 'approved_at', 'journal_entry_id',
    ];

    protected $casts = [
        'amount' => 'float',
        'approved_at' => 'datetime',
    ];

    public function staff()
    {
        return $this->belongsTo(Staff::class, 'staff_id')->withTrashed();
    }

    public function shop()
    {
        return $this->belongsTo(Shops::class);
    }

    public function paidFrom()
    {
        return $this->belongsTo(Account::class, 'paid_from_account_id');
    }

    public function creator()
    {
        return $this->belongsTo(Users::class, 'created_by')->withTrashed();
    }

    public function approver()
    {
        return $this->belongsTo(Users::class, 'approved_by')->withTrashed();
    }

    public function journalEntry()
    {
        return $this->belongsTo(JournalEntry::class);
    }

    public function isPending(): bool
    {
        return $this->status === self::PENDING;
    }

    public function isApproved(): bool
    {
        return $this->status === self::APPROVED;
    }

    /** "November 2026". */
    public function periodLabel(): string
    {
        return Carbon::createFromFormat('!Y-m', $this->period)->format('F Y');
    }

    public function staffName(): string
    {
        return $this->staff?->full_name ?: ($this->staff?->name ?? 'Removed staff');
    }
}
