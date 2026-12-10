<?php

namespace App\Services\Accounting;

use App\Models\Account;
use App\Models\JournalEntry;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

/**
 * The money accounts a payment can come out of: every active child account
 * under 1110 Cash and Cash Equivalents (cash in hand, banks, mobile money...),
 * with its balance in the ledger.
 *
 * Balances are checked while the ledger is being kept, i.e. while automatic
 * posting is on: then sales add to these accounts and payments take from
 * them. With posting off the ledger does not follow the money, so nothing is
 * refused.
 */
class MoneyAccounts
{
    public const ROOT_CODE = '1110';

    private ?Collection $accounts = null;

    public function __construct(private LedgerService $ledger, private AccountMappingService $map)
    {
    }

    /** Whether the accounting tables exist (they may not on an older database). */
    public static function available(): bool
    {
        static $available = null;

        return $available ??= Schema::hasTable('accounts') && Schema::hasTable('journal_entry_lines');
    }

    /** Whether payments are checked against balances. */
    public static function checking(): bool
    {
        return self::available() && PostingSettings::enabled();
    }

    /** The money accounts, by code, each with ->balance. */
    public function all(): Collection
    {
        if ($this->accounts !== null) {
            return $this->accounts;
        }
        if (!self::available() || !($root = Account::where('code', self::ROOT_CODE)->first())) {
            return $this->accounts = collect();
        }

        $accounts = Account::whereIn('id', $this->ledger->accountIds($root))
            ->where('is_parent', false)->where('status', 'active')->orderBy('code')->get();
        $balances = $this->balances($accounts->pluck('id')->all());

        return $this->accounts = $accounts->each(fn ($a) => $a->balance = $balances[$a->id] ?? 0.0)->keyBy('id');
    }

    /** Debit minus credit of everything posted (a reversal and what it reverses cancel out). */
    public function balances(array $ids): array
    {
        return DB::table('journal_entry_lines')->whereIn('account_id', $ids)
            ->groupBy('account_id')->selectRaw('account_id, sum(debit) - sum(credit) as balance')
            ->pluck('balance', 'account_id')->map(fn ($v) => round((float) $v, 2))->all();
    }

    public function balance(int $accountId): float
    {
        return $this->balances([$accountId])[$accountId] ?? 0.0;
    }

    /** The account a mapping purpose points at (e.g. "expense_payment"), when it is a money account. */
    public function default(string $purpose): ?Account
    {
        if (!self::available()) {
            return null;
        }
        $account = $this->map->forGeneral($purpose);

        return $account ? $this->all()->get($account->id) : null;
    }

    /**
     * The account to record for a payment: the one chosen, which must be a
     * money account, else the default for the purpose. Null when there is no
     * chart of accounts.
     */
    public function resolve($chosenId, string $purpose, string $field = 'paid_from_account_id'): ?Account
    {
        if (!self::available() || $this->all()->isEmpty()) {
            return null;
        }
        if ($chosenId === null || $chosenId === '') {
            return $this->default($purpose);
        }

        return $this->all()->get((int) $chosenId)
            ?? throw ValidationException::withMessages([$field => 'Choose the money account it is paid from (cash, bank or mobile money).']);
    }

    /**
     * Refuse paying $amount out of $account when its balance is short.
     *
     * $source / $sourceId: the record being changed, if any. What its live
     * entry already took out of the account is given back first, so editing
     * an expense only needs the difference.
     */
    public function ensureEnough(?Account $account, float $amount, ?string $source = null, ?int $sourceId = null, string $field = 'paid_from_account_id'): void
    {
        if (!$account || $amount <= 0 || !self::checking()) {
            return;
        }

        // Payments from the same account wait for each other here.
        Account::whereKey($account->id)->lockForUpdate()->first();

        $available = $this->balance($account->id) + ($source && $sourceId ? $this->takenBy($source, $sourceId, $account->id) : 0);
        if ($amount > $available + 0.005) {
            throw ValidationException::withMessages([$field => self::shortMessage($account, $available, $amount)]);
        }
    }

    public static function shortMessage(Account $account, float $available, float $amount): string
    {
        return 'Not enough balance in ' . $account->name
            . '. Available: Tsh ' . number_format(max($available, 0), 2)
            . ', needed: Tsh ' . number_format($amount, 2)
            . '. Choose another account, or record the money coming into this one first.';
    }

    /** What a record's live entry took out of the account (credit minus debit). */
    private function takenBy(string $sourceType, int $sourceId, int $accountId): float
    {
        return (float) DB::table('journal_entry_lines')
            ->join('journal_entries', 'journal_entries.id', '=', 'journal_entry_lines.journal_entry_id')
            ->where('journal_entries.source_type', $sourceType)->where('journal_entries.source_id', $sourceId)
            ->where('journal_entries.status', JournalEntry::POSTED)
            ->where('journal_entry_lines.account_id', $accountId)
            ->selectRaw('coalesce(sum(credit) - sum(debit), 0) as taken')->value('taken');
    }
}
