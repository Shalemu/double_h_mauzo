<?php

namespace App\Services\Accounting;

use App\Models\JournalEntry;
use App\Models\SalaryPayment;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

/**
 * Approving a salary posts it to the ledger (debit the wages expense, credit
 * the money account it is paid from) after checking that account holds
 * enough. Cancelling an approved salary reverses that entry.
 */
class SalaryPosting
{
    public function __construct(
        private JournalService $journal,
        private MoneyAccounts $money,
        private AccountMappingService $map,
    ) {
    }

    public function approve(SalaryPayment $salary): SalaryPayment
    {
        return DB::transaction(function () use ($salary) {
            $salary = SalaryPayment::with('staff')->lockForUpdate()->findOrFail($salary->id);
            if (!$salary->isPending()) {
                throw ValidationException::withMessages(['salary' => 'This salary has already been ' . $salary->status . '.']);
            }

            $account = $this->money->resolve($salary->paid_from_account_id, 'expense_payment');
            $wages = MoneyAccounts::available() ? $this->map->forGeneral('wages') : null;
            if (!$account || !$wages) {
                throw ValidationException::withMessages(['salary' => 'Set up the Chart of Accounts and Account Mapping (wages, money accounts) before approving salaries.']);
            }
            $this->money->ensureEnough($account, $salary->amount, field: 'salary');

            $entry = $this->journal->post([
                'entry_date' => now()->toDateString(),
                'description' => 'Salary ' . $salary->periodLabel() . ' · ' . $salary->staffName(),
                'reference' => 'SAL-' . $salary->id,
                'source_type' => SalaryPayment::SOURCE,
                'source_id' => $salary->id,
                'shop_id' => $salary->shop_id,
            ], [
                ['account_id' => $wages->id, 'debit' => $salary->amount, 'credit' => 0, 'memo' => 'Salary ' . $salary->periodLabel()],
                ['account_id' => $account->id, 'debit' => 0, 'credit' => $salary->amount, 'memo' => 'Paid to ' . $salary->staffName()],
            ]);

            $salary->update([
                'status' => SalaryPayment::APPROVED,
                'paid_from_account_id' => $account->id,
                'approved_by' => Auth::id(),
                'approved_at' => now(),
                'journal_entry_id' => $entry->id,
            ]);

            return $salary;
        });
    }

    public function cancel(SalaryPayment $salary, string $reason): SalaryPayment
    {
        return DB::transaction(function () use ($salary, $reason) {
            $salary = SalaryPayment::lockForUpdate()->findOrFail($salary->id);
            if (!$salary->isApproved()) {
                throw ValidationException::withMessages(['salary' => 'Only an approved salary can be cancelled.']);
            }

            $entry = JournalEntry::where('source_type', SalaryPayment::SOURCE)->where('source_id', $salary->id)
                ->where('status', JournalEntry::POSTED)->first();
            if ($entry) {
                $this->journal->reverse($entry, max(now()->toDateString(), $entry->entry_date->toDateString()), 'Salary cancelled: ' . $reason);
            }

            $salary->update(['status' => SalaryPayment::CANCELLED, 'status_reason' => $reason]);

            return $salary;
        });
    }
}
