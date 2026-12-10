<?php

namespace App\Services\Accounting;

use App\Models\Account;
use App\Models\JournalEntry;
use App\Models\JournalEntryLine;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

/**
 * The only way anything is written to the general ledger. Every entry
 * balances, uses active child accounts only, and a source record never has
 * more than one live entry.
 */
class JournalService
{
    /**
     * $header: entry_date, description, reference?, source_type?, source_id?, shop_id?, reversal_of_id?
     * $lines:  [['account_id' => .., 'debit' => .., 'credit' => .., 'memo' => ..], ...]
     * $manual: keyed in by a user, so every account must allow manual posting.
     */
    public function post(array $header, array $lines, bool $manual = false): JournalEntry
    {
        $lines = $this->cleanLines($lines);
        $this->assertValid($lines, $manual);

        return DB::transaction(function () use ($header, $lines) {
            $sourceType = $header['source_type'] ?? JournalEntry::MANUAL;
            $sourceId = $header['source_id'] ?? null;

            if ($sourceId !== null && $sourceType !== JournalEntry::REVERSAL
                && JournalEntry::where('source_type', $sourceType)->where('source_id', $sourceId)
                    ->where('status', JournalEntry::POSTED)->lockForUpdate()->exists()) {
                throw ValidationException::withMessages(['lines' => 'This record has already been posted to the ledger.']);
            }

            $entry = JournalEntry::create([
                'entry_number' => $this->nextNumber(),
                'entry_date' => $header['entry_date'],
                'description' => mb_substr($header['description'], 0, 255),
                'reference' => $header['reference'] ?? null,
                'source_type' => $sourceType,
                'source_id' => $sourceId,
                'status' => JournalEntry::POSTED,
                'total' => round(array_sum(array_column($lines, 'debit')), 2),
                'shop_id' => $header['shop_id'] ?? null,
                'reversal_of_id' => $header['reversal_of_id'] ?? null,
                'created_by' => Auth::id(),
            ]);

            foreach ($lines as $line) {
                JournalEntryLine::create($line + ['journal_entry_id' => $entry->id]);
            }

            return $entry;
        });
    }

    /**
     * Cancel an entry with an equal and opposite one dated $date. The
     * original stays in the ledger, marked reversed.
     */
    public function reverse(JournalEntry $entry, string $date, string $reason): JournalEntry
    {
        return DB::transaction(function () use ($entry, $date, $reason) {
            $entry = JournalEntry::with('lines')->lockForUpdate()->findOrFail($entry->id);

            if ($entry->status === JournalEntry::REVERSED) {
                throw ValidationException::withMessages(['reason' => 'This entry has already been reversed.']);
            }
            if ($entry->source_type === JournalEntry::REVERSAL) {
                throw ValidationException::withMessages(['reason' => 'A reversing entry cannot itself be reversed.']);
            }

            $reversal = $this->post([
                'entry_date' => $date,
                'description' => 'Reversal of ' . $entry->entry_number . ': ' . $entry->description,
                'reference' => $entry->reference,
                'source_type' => JournalEntry::REVERSAL,
                'source_id' => $entry->id,
                'shop_id' => $entry->shop_id,
                'reversal_of_id' => $entry->id,
            ], $entry->lines->map(fn ($line) => [
                'account_id' => $line->account_id,
                'debit' => $line->credit,
                'credit' => $line->debit,
                'memo' => $line->memo,
            ])->all());

            $entry->update([
                'status' => JournalEntry::REVERSED,
                'reversed_by_id' => $reversal->id,
                'reversal_reason' => mb_substr($reason, 0, 255),
            ]);

            return $reversal;
        });
    }

    private function cleanLines(array $lines): array
    {
        return collect($lines)
            ->map(fn ($line) => [
                'account_id' => !empty($line['account_id']) ? (int) $line['account_id'] : null,
                'debit' => round((float) ($line['debit'] ?? 0), 2),
                'credit' => round((float) ($line['credit'] ?? 0), 2),
                'memo' => isset($line['memo']) && trim((string) $line['memo']) !== '' ? mb_substr(trim((string) $line['memo']), 0, 255) : null,
            ])
            ->filter(fn ($line) => $line['debit'] > 0 || $line['credit'] > 0)
            ->values()
            ->all();
    }

    private function assertValid(array $lines, bool $manual = false): void
    {
        if (count($lines) < 2) {
            throw ValidationException::withMessages(['lines' => 'An entry needs at least two lines: one debit and one credit.']);
        }

        $accounts = Account::whereIn('id', array_filter(array_column($lines, 'account_id')))->get()->keyBy('id');

        foreach ($lines as $number => $line) {
            $row = 'Line ' . ($number + 1) . ': ';
            $account = $accounts->get($line['account_id']);

            if (!$account) {
                throw ValidationException::withMessages(['lines' => $row . 'choose an account.']);
            }
            if ($account->is_parent) {
                throw ValidationException::withMessages(['lines' => $row . "{$account->code} {$account->name} is a parent account: post to one of its child accounts."]);
            }
            if (!$account->isActive()) {
                throw ValidationException::withMessages(['lines' => $row . "{$account->code} {$account->name} is inactive."]);
            }
            if ($manual && !$account->allow_manual_posting) {
                throw ValidationException::withMessages(['lines' => $row . "{$account->code} {$account->name} does not allow manual posting."]);
            }
            if ($line['debit'] < 0 || $line['credit'] < 0) {
                throw ValidationException::withMessages(['lines' => $row . 'amounts cannot be negative.']);
            }
            if (($line['debit'] > 0) === ($line['credit'] > 0)) {
                throw ValidationException::withMessages(['lines' => $row . 'enter either a debit or a credit, not both.']);
            }
        }

        // The same account on both sides of a manual entry cancels out (an
        // opening balance of CRDB against CRDB nets to 0): the other side
        // belongs in another account, such as Opening Balance Equity.
        if ($manual) {
            $debited = collect($lines)->where('debit', '>', 0)->pluck('account_id')->unique();
            $both = collect($lines)->where('credit', '>', 0)->pluck('account_id')->unique()->intersect($debited)->first();
            if ($both) {
                $account = $accounts->get($both);
                throw ValidationException::withMessages(['lines' => "{$account->code} {$account->name} cannot be both debited and credited. Use a different account for the other side."]);
            }
        }

        $debits = round(array_sum(array_column($lines, 'debit')), 2);
        $credits = round(array_sum(array_column($lines, 'credit')), 2);
        if (abs($debits - $credits) > 0.004) {
            throw ValidationException::withMessages([
                'lines' => 'Debits (' . number_format($debits, 2) . ') and credits (' . number_format($credits, 2) . ') must be equal.',
            ]);
        }
    }

    /** JE-000001, JE-000002… */
    private function nextNumber(): string
    {
        $last = JournalEntry::lockForUpdate()->orderByDesc('id')->value('entry_number');
        $next = $last ? ((int) preg_replace('/\D/', '', $last)) + 1 : 1;

        return 'JE-' . str_pad((string) $next, 6, '0', STR_PAD_LEFT);
    }
}
