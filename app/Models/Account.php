<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Schema;

/**
 * One account in the chart. A parent account is a heading that groups and
 * totals its child accounts; transactions are posted to child accounts.
 */
class Account extends Model
{
    protected $fillable = [
        'account_category_id', 'parent_id', 'code', 'name', 'is_parent', 'account_type',
        'description', 'status', 'is_system', 'allow_manual_posting', 'created_by', 'updated_by',
    ];

    protected $casts = [
        'is_parent' => 'boolean',
        'is_system' => 'boolean',
        'allow_manual_posting' => 'boolean',
    ];

    public function category()
    {
        return $this->belongsTo(AccountCategory::class, 'account_category_id');
    }

    public function parent()
    {
        return $this->belongsTo(self::class, 'parent_id');
    }

    public function children()
    {
        return $this->hasMany(self::class, 'parent_id')->orderBy('code');
    }

    public function isActive(): bool
    {
        return $this->status === 'active';
    }

    /**
     * Has anything been posted to it? Then it must keep its level and
     * category, and cannot be deleted. Always false until the journal module
     * (journal_entry_lines) exists.
     */
    public function hasPostings(): bool
    {
        return Schema::hasTable('journal_entry_lines')
            && \Illuminate\Support\Facades\DB::table('journal_entry_lines')->where('account_id', $this->id)->exists();
    }
}
