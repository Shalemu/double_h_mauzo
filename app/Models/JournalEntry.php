<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

/**
 * One posting in the general ledger. Its lines always balance (debits =
 * credits). Entries are never edited: a change is cancelled by a reversing
 * entry and posted again.
 */
class JournalEntry extends Model
{
    public const POSTED = 'posted';
    public const REVERSED = 'reversed';

    public const MANUAL = 'manual';
    public const REVERSAL = 'reversal';

    protected $fillable = [
        'entry_number', 'entry_date', 'description', 'reference', 'source_type', 'source_id', 'status',
        'total', 'shop_id', 'reversal_of_id', 'reversed_by_id', 'reversal_reason', 'created_by',
    ];

    protected $casts = [
        'entry_date' => 'date',
        'total' => 'float',
    ];

    public function lines()
    {
        return $this->hasMany(JournalEntryLine::class)->orderBy('id');
    }

    public function shop()
    {
        return $this->belongsTo(Shops::class);
    }

    public function reversalOf()
    {
        return $this->belongsTo(self::class, 'reversal_of_id');
    }

    public function reversedBy()
    {
        return $this->belongsTo(self::class, 'reversed_by_id');
    }

    public function creator()
    {
        return $this->belongsTo(Users::class, 'created_by')->withTrashed();
    }

    public function isManual(): bool
    {
        return $this->source_type === self::MANUAL;
    }

    public function isAutomatic(): bool
    {
        return !in_array($this->source_type, [self::MANUAL, self::REVERSAL], true);
    }

    /** "Admin Name", or "System" for postings made with nobody signed in. */
    public function creatorName(): string
    {
        $creator = $this->creator;

        return $creator ? (trim($creator->full_name) ?: ($creator->name ?: 'User #' . $creator->id)) : 'System';
    }

    public function sourceLabel(): string
    {
        return match ($this->source_type) {
            self::MANUAL => 'Manual',
            self::REVERSAL => 'Reversal',
            'sale' => 'Sale',
            'purchase' => 'Purchase',
            'supplier_payment' => 'Supplier Payment',
            'expense' => 'Expense',
            'salary' => 'Salary Payment',
            default => ucwords(str_replace('_', ' ', (string) $this->source_type)),
        };
    }
}
