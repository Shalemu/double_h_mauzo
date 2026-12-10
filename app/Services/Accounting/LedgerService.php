<?php

namespace App\Services\Accounting;

use App\Models\Account;
use App\Models\JournalEntry;
use App\Models\JournalEntryLine;
use Illuminate\Database\Eloquent\Builder;

/**
 * Reads the general ledger. Balances are shown the way an account normally
 * runs: debit-balance accounts (assets, expenses) go up with debits,
 * credit-balance accounts (liabilities, equity, income) with credits.
 */
class LedgerService
{
    /** Accounts the balance sheet lists even at zero (to line up with a compared date). */
    private array $alsoShow = [];

    /**
     * Every movement on one account (a parent: all accounts below it, at any
     * depth) between $from and $to, with the opening balance before $from
     * and a running balance on each line.
     *
     * $hideReversed leaves out entries that were reversed and the reversals
     * themselves: they cancel out, so the balances are the same.
     */
    public function accountLedger(Account $account, string $from, string $to, bool $hideReversed = false, int $perPage = 25): array
    {
        $ids = $this->accountIds($account);
        $sign = ($account->category?->normal_balance ?? 'debit') === 'credit' ? -1 : 1;

        $base = JournalEntryLine::query()
            ->join('journal_entries', 'journal_entries.id', '=', 'journal_entry_lines.journal_entry_id')
            ->whereIn('journal_entry_lines.account_id', $ids ?: [0])
            ->when($hideReversed, fn (Builder $q) => $q
                ->where('journal_entries.status', JournalEntry::POSTED)
                ->where('journal_entries.source_type', '!=', JournalEntry::REVERSAL));

        $net = fn (Builder $q) => (float) $q->selectRaw('coalesce(sum(journal_entry_lines.debit), 0) - coalesce(sum(journal_entry_lines.credit), 0) as net')->value('net');

        $opening = round($sign * $net((clone $base)->whereDate('journal_entries.entry_date', '<', $from)), 2);

        $period = (clone $base)
            ->whereDate('journal_entries.entry_date', '>=', $from)
            ->whereDate('journal_entries.entry_date', '<=', $to);

        $totals = (clone $period)
            ->selectRaw('coalesce(sum(journal_entry_lines.debit), 0) as debit, coalesce(sum(journal_entry_lines.credit), 0) as credit, count(*) as line_count')
            ->first();

        $lines = (clone $period)
            ->with('account')
            ->select('journal_entry_lines.*', 'journal_entries.entry_number', 'journal_entries.entry_date', 'journal_entries.description',
                'journal_entries.reference', 'journal_entries.source_type', 'journal_entries.status')
            ->orderBy('journal_entries.entry_date')
            ->orderBy('journal_entries.id')
            ->orderBy('journal_entry_lines.id')
            ->paginate($perPage)
            ->withQueryString();

        // A later page starts from the balance after everything on the pages before it.
        $balance = $opening;
        if ($lines->currentPage() > 1 && $lines->count()) {
            $first = $lines->first();
            $balance += $sign * $net((clone $period)->where(fn ($q) => $q
                ->whereDate('journal_entries.entry_date', '<', $first->entry_date)
                ->orWhere(fn ($q) => $q
                    ->whereDate('journal_entries.entry_date', '=', $first->entry_date)
                    ->where(fn ($q) => $q
                        ->where('journal_entries.id', '<', $first->journal_entry_id)
                        ->orWhere(fn ($q) => $q
                            ->where('journal_entries.id', $first->journal_entry_id)
                            ->where('journal_entry_lines.id', '<', $first->id))))));
        }
        $lines->getCollection()->each(function ($line) use (&$balance, $sign) {
            $balance = round($balance + $sign * ((float) $line->debit - (float) $line->credit), 2);
            $line->running_balance = $balance;
        });

        return [
            'opening' => $opening,
            'lines' => $lines,
            'debit' => round((float) $totals->debit, 2),
            'credit' => round((float) $totals->credit, 2),
            'count' => (int) $totals->line_count,
            'closing' => round($opening + $sign * ((float) $totals->debit - (float) $totals->credit), 2),
            'normal' => $sign === 1 ? 'debit' : 'credit',
        ];
    }

    /**
     * Trial balance as at $asOf: every child account's balance on its debit
     * or credit side, laid out as the chart (category › parents › accounts).
     * A parent row shows the net balance of everything under it. Category
     * and grand totals add the debit and credit columns, so the grand totals
     * must be equal.
     *
     * Each row: account, depth, ancestors (ids), is_parent, debit, credit,
     * active (has postings).
     */
    public function trialBalance(string $asOf, bool $includeZero = false): array
    {
        $totals = JournalEntryLine::query()
            ->join('journal_entries', 'journal_entries.id', '=', 'journal_entry_lines.journal_entry_id')
            ->whereDate('journal_entries.entry_date', '<=', $asOf)
            ->groupBy('journal_entry_lines.account_id')
            ->selectRaw('journal_entry_lines.account_id, sum(journal_entry_lines.debit) as debit, sum(journal_entry_lines.credit) as credit')
            ->get()
            ->keyBy('account_id');

        $accounts = Account::orderBy('code')->get();
        $children = $accounts->groupBy(fn ($a) => $a->parent_id ?? 0);
        $byId = $accounts->keyBy('id');

        // Rows for one account and everything under it, in chart order.
        $walk = function (Account $account, int $depth, array $ancestors, array &$seen) use (&$walk, $children, $totals, $includeZero) {
            if (isset($seen[$account->id])) {
                return ['rows' => [], 'net' => 0.0, 'debit' => 0.0, 'credit' => 0.0];
            }
            $seen[$account->id] = true;

            if (!$account->is_parent) {
                $total = $totals->get($account->id);
                $net = round((float) ($total->debit ?? 0) - (float) ($total->credit ?? 0), 2);
                $show = $total ? true : ($includeZero && $account->isActive());
                $row = (object) [
                    'account' => $account, 'depth' => $depth, 'ancestors' => $ancestors, 'is_parent' => false,
                    'debit' => max($net, 0), 'credit' => max(-$net, 0), 'active' => (bool) $total,
                ];

                return ['rows' => $show ? [$row] : [], 'net' => $net, 'debit' => $row->debit, 'credit' => $row->credit];
            }

            $rows = [];
            $net = $debit = $credit = 0.0;
            foreach ($children->get($account->id, []) as $child) {
                $sub = $walk($child, $depth + 1, array_merge($ancestors, [$account->id]), $seen);
                array_push($rows, ...$sub['rows']);
                $net += $sub['net'];
                $debit += $sub['debit'];
                $credit += $sub['credit'];
            }
            if (!$rows) {
                return ['rows' => [], 'net' => 0.0, 'debit' => 0.0, 'credit' => 0.0];
            }
            $net = round($net, 2);
            array_unshift($rows, (object) [
                'account' => $account, 'depth' => $depth, 'ancestors' => $ancestors, 'is_parent' => true,
                'debit' => max($net, 0), 'credit' => max(-$net, 0), 'count' => collect($rows)->where('is_parent', false)->count(),
            ]);

            return ['rows' => $rows, 'net' => $net, 'debit' => $debit, 'credit' => $credit];
        };

        $seen = [];
        $sections = [];
        $grandDebit = $grandCredit = 0.0;
        foreach (\App\Models\AccountCategory::orderBy('code')->orderBy('id')->get() as $category) {
            // Top of the tree in this category: no parent, or a parent elsewhere.
            $roots = $accounts->filter(fn ($a) => (int) $a->account_category_id === $category->id
                && (!$a->parent_id || !isset($byId[$a->parent_id]) || (int) $byId[$a->parent_id]->account_category_id !== $category->id));

            $rows = [];
            $debit = $credit = 0.0;
            foreach ($roots as $root) {
                $sub = $walk($root, 0, [], $seen);
                array_push($rows, ...$sub['rows']);
                $debit += $sub['debit'];
                $credit += $sub['credit'];
            }
            if (!$rows) {
                continue;
            }
            $grandDebit += $debit;
            $grandCredit += $credit;
            $sections[] = (object) [
                'category' => $category, 'rows' => $rows,
                'debit' => round($debit, 2), 'credit' => round($credit, 2),
                'net' => round($debit - $credit, 2),
            ];
        }

        return [
            'sections' => $sections,
            'debit' => round($grandDebit, 2),
            'credit' => round($grandCredit, 2),
            'accounts' => $totals->count(),
        ];
    }

    /**
     * Profit & Loss for $from..$to.
     *
     * Income splits into revenue (sales, less returns and discounts) and
     * other income; expenses into cost of sales and operating expenses, by
     * the account type of the account or the parent above it ("Other
     * Income", "Cost of Sales"). Amounts are signed the way the section
     * runs: a sales return reduces revenue, so it shows negative.
     *
     * Each section: title, groups (parent, rows [account, amount], total), total.
     */
    public function profitAndLoss(string $from, string $to): array
    {
        $totals = JournalEntryLine::query()
            ->join('journal_entries', 'journal_entries.id', '=', 'journal_entry_lines.journal_entry_id')
            ->whereDate('journal_entries.entry_date', '>=', $from)
            ->whereDate('journal_entries.entry_date', '<=', $to)
            ->groupBy('journal_entry_lines.account_id')
            ->selectRaw('journal_entry_lines.account_id, sum(journal_entry_lines.debit) as debit, sum(journal_entry_lines.credit) as credit')
            ->get()
            ->keyBy('account_id');

        $accounts = Account::with('category')->orderBy('code')->get();
        $byId = $accounts->keyBy('id');
        $chain = function (Account $account) use ($byId) {
            $chain = [$account];
            $seen = [$account->id => true];
            while ($account->parent_id && isset($byId[$account->parent_id]) && !isset($seen[$account->parent_id])) {
                $account = $byId[$account->parent_id];
                $seen[$account->id] = true;
                $chain[] = $account;
            }
            return $chain; // the account first, the top parent last
        };
        $typed = fn (array $chain, array $words) => collect($chain)->contains(function ($a) use ($words) {
            $text = mb_strtolower($a->account_type . ' ' . $a->name);
            return collect($words)->contains(fn ($w) => str_contains($text, $w));
        });

        $buckets = ['revenue' => [], 'cost_of_sales' => [], 'other_income' => [], 'expenses' => []];
        foreach ($accounts as $account) {
            $total = $totals->get($account->id);
            $kind = $account->is_parent || !$total ? null : $this->kind($account);
            if (!$kind) {
                continue;
            }
            $parents = $chain($account);
            $amount = round($kind === 'income'
                ? (float) $total->credit - (float) $total->debit
                : (float) $total->debit - (float) $total->credit, 2);
            if (abs($amount) < 0.005) {
                continue;
            }
            $section = $kind === 'income'
                ? ($typed($parents, ['other income']) ? 'other_income' : 'revenue')
                : ($typed($parents, ['cost of sales', 'cost of goods']) ? 'cost_of_sales' : 'expenses');
            $top = count($parents) > 1 ? end($parents) : null;
            $buckets[$section][] = (object) ['account' => $account, 'parent' => $top, 'amount' => $amount];
        }

        $titles = ['revenue' => 'Revenue', 'cost_of_sales' => 'Cost of sales', 'other_income' => 'Other income', 'expenses' => 'Operating expenses'];
        $sections = [];
        foreach ($buckets as $key => $rows) {
            $groups = collect($rows)->groupBy(fn ($row) => $row->parent?->id ?? 0)
                ->map(fn ($groupRows) => (object) [
                    'parent' => $groupRows->first()->parent,
                    'rows' => $groupRows->values(),
                    'total' => round($groupRows->sum('amount'), 2),
                ])
                ->sortBy(fn ($group) => $group->parent?->code ?? $group->rows->first()->account->code)
                ->values();
            $sections[$key] = (object) ['key' => $key, 'title' => $titles[$key], 'groups' => $groups, 'total' => round(collect($rows)->sum('amount'), 2)];
        }

        $revenue = $sections['revenue']->total;
        $gross = round($revenue - $sections['cost_of_sales']->total, 2);
        $net = round($gross + $sections['other_income']->total - $sections['expenses']->total, 2);

        return [
            'sections' => $sections,
            'gross_profit' => $gross,
            'net_profit' => $net,
            'gross_margin' => $revenue > 0 ? round($gross / $revenue * 100, 1) : null,
            'net_margin' => $revenue > 0 ? round($net / $revenue * 100, 1) : null,
            'has_activity' => collect($buckets)->flatten(1)->isNotEmpty(),
        ];
    }

    /**
     * Balance Sheet as at $asOf: Assets = Liabilities + Equity.
     *
     * Income and expenses are not closed into retained earnings (there is no
     * year-end close), so equity also carries the profit: this financial
     * year's up to $asOf (from $yearStart) and earlier years' separately.
     *
     * Each section: title, rows (account, depth, ancestors, is_parent,
     * amount: positive on the side the section runs), total.
     */
    public function balanceSheet(string $asOf, ?string $yearStart, array $alsoShow = []): array
    {
        $this->alsoShow = array_flip($alsoShow);
        $net = JournalEntryLine::query()
            ->join('journal_entries', 'journal_entries.id', '=', 'journal_entry_lines.journal_entry_id')
            ->whereDate('journal_entries.entry_date', '<=', $asOf)
            ->groupBy('journal_entry_lines.account_id')
            ->selectRaw('journal_entry_lines.account_id, sum(journal_entry_lines.debit) - sum(journal_entry_lines.credit) as net')
            ->pluck('net', 'account_id')
            ->map(fn ($v) => round((float) $v, 2));

        $accounts = Account::with('category')->orderBy('code')->get();
        $sections = [];
        foreach (['asset' => ['Assets', 1], 'liability' => ['Liabilities', -1], 'equity' => ['Equity', -1]] as $kind => [$title, $sign]) {
            $inKind = $accounts->filter(fn ($a) => $this->statementKind($a) === $kind);
            $rows = $this->tree($inKind, $net, $sign);
            $sections[$kind] = (object) [
                'key' => $kind, 'title' => $title, 'rows' => $rows,
                'total' => round(collect($rows)->where('depth', 0)->sum('amount'), 2),
            ];
        }

        $yearStart = $yearStart && $yearStart <= $asOf ? $yearStart : null;
        $profit = fn (?string $from, string $to) => round(
            $this->profitAndLossNet($from, $to), 2);
        $currentProfit = $profit($yearStart, $asOf);
        $priorProfit = $yearStart ? $profit(null, \Illuminate\Support\Carbon::parse($yearStart)->subDay()->toDateString()) : 0.0;

        $equity = round($sections['equity']->total + $currentProfit + $priorProfit, 2);
        $liabilitiesAndEquity = round($sections['liability']->total + $equity, 2);

        return [
            'sections' => $sections,
            'current_profit' => $currentProfit,
            'prior_profit' => $priorProfit,
            'year_start' => $yearStart,
            'total_equity' => $equity,
            'liabilities_and_equity' => $liabilitiesAndEquity,
            'difference' => round($sections['asset']->total - $liabilitiesAndEquity, 2),
            'has_activity' => $net->isNotEmpty(),
        ];
    }

    /** Net profit of entries dated $from..$to (all history when $from is null). */
    private function profitAndLossNet(?string $from, string $to): float
    {
        $lines = JournalEntryLine::query()
            ->join('journal_entries', 'journal_entries.id', '=', 'journal_entry_lines.journal_entry_id')
            ->when($from, fn ($q) => $q->whereDate('journal_entries.entry_date', '>=', $from))
            ->whereDate('journal_entries.entry_date', '<=', $to)
            ->groupBy('journal_entry_lines.account_id')
            ->selectRaw('journal_entry_lines.account_id, sum(journal_entry_lines.credit) - sum(journal_entry_lines.debit) as net')
            ->pluck('net', 'account_id');
        if ($lines->isEmpty()) {
            return 0.0;
        }

        // Income and expenses alike: credits less debits is the profit.
        return (float) Account::with('category')->whereIn('id', $lines->keys())->get()
            ->filter(fn ($a) => in_array($this->kind($a), ['income', 'expense'], true))
            ->sum(fn ($a) => (float) $lines[$a->id]);
    }

    /**
     * Accounts with a balance laid out as their tree: a parent row carries
     * the total under it. Amount = net (debit − credit) × $sign.
     */
    private function tree($accounts, $net, int $sign): array
    {
        $byId = $accounts->keyBy('id');
        $children = $accounts->groupBy(fn ($a) => $a->parent_id && isset($byId[$a->parent_id]) ? $a->parent_id : 0);
        $seen = [];

        $walk = function (Account $account, int $depth, array $ancestors) use (&$walk, &$seen, $children, $net, $sign) {
            if (isset($seen[$account->id])) {
                return [[], 0.0];
            }
            $seen[$account->id] = true;
            if (!$account->is_parent) {
                $has = $net->has($account->id) && abs($net[$account->id]) >= 0.005;
                if (!$has && !isset($this->alsoShow[$account->id])) {
                    return [[], 0.0];
                }
                $amount = round(($net[$account->id] ?? 0) * $sign, 2);

                return [[(object) ['account' => $account, 'depth' => $depth, 'ancestors' => $ancestors, 'is_parent' => false, 'amount' => $amount]], $amount];
            }
            $rows = [];
            $total = 0.0;
            foreach ($children->get($account->id, []) as $child) {
                [$sub, $subTotal] = $walk($child, $depth + 1, array_merge($ancestors, [$account->id]));
                array_push($rows, ...$sub);
                $total += $subTotal;
            }
            if (!$rows) {
                return [[], 0.0];
            }
            array_unshift($rows, (object) ['account' => $account, 'depth' => $depth, 'ancestors' => $ancestors, 'is_parent' => true, 'amount' => round($total, 2)]);

            return [$rows, $total];
        };

        $rows = [];
        foreach ($children->get(0, []) as $root) {
            [$sub] = $walk($root, 0, []);
            array_push($rows, ...$sub);
        }

        return $rows;
    }

    /** asset, liability, equity, income or expense (null when unknown). */
    public function statementKind(Account $account): ?string
    {
        $category = $account->category;
        if (!$category) {
            return null;
        }
        if ($category->is_default) {
            return match ($category->name) {
                'Assets' => 'asset', 'Liabilities' => 'liability', 'Equity' => 'equity', 'Income' => 'income', 'Expenses' => 'expense', default => null,
            };
        }

        return match (substr((string) $category->code, 0, 1)) {
            '1' => 'asset', '2' => 'liability', '3' => 'equity', '4' => 'income', '5', '6', '7', '8', '9' => 'expense', default => null,
        };
    }

    /**
     * "income", "expense", or null for balance-sheet accounts. Default
     * categories go by name; a category the business added goes by its code
     * (4… income, 5–9… expenses).
     */
    public function kind(Account $account): ?string
    {
        $kind = $this->statementKind($account);

        return in_array($kind, ['income', 'expense'], true) ? $kind : null;
    }

    /** The account itself, or every account below a parent (any depth). */
    public function accountIds(Account $account): array
    {
        if (!$account->is_parent) {
            return [$account->id];
        }

        $children = Account::pluck('parent_id', 'id')->groupBy(fn ($parent) => $parent ?? 0, true)
            ->map(fn ($group) => $group->keys()->all());
        $ids = [];
        $queue = [$account->id];
        $seen = [];
        while ($queue) {
            $id = array_shift($queue);
            if (isset($seen[$id])) {
                continue;
            }
            $seen[$id] = true;
            foreach ($children->get($id, []) as $child) {
                $ids[] = $child;
                $queue[] = $child;
            }
        }

        return $ids;
    }
}
