<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\Account;
use App\Models\FinancialYear;
use App\Services\Accounting\LedgerService;
use Illuminate\Http\Request;

/**
 * Accounting › Account Ledger: every movement on one account (or a parent
 * and everything below it), with opening, running and closing balances.
 * Permission: ledger.view.
 */
class AccountLedgerController extends Controller
{
    public function __construct(private LedgerService $ledger)
    {
    }

    public function index(Request $request)
    {
        $year = FinancialYear::current();
        $filters = [
            'account' => $request->integer('account') ?: null,
            'date_from' => $this->date($request->input('date_from')) ?? now()->startOfMonth()->toDateString(),
            'date_to' => $this->date($request->input('date_to')) ?? now()->toDateString(),
            'hide_reversed' => $request->boolean('hide_reversed'),
        ];
        if ($filters['date_from'] > $filters['date_to']) {
            [$filters['date_from'], $filters['date_to']] = [$filters['date_to'], $filters['date_from']];
        }

        $all = Account::with('category')->orderBy('code')->get();
        $account = $filters['account'] ? $all->firstWhere('id', $filters['account']) : null;

        return view('pages.accounting.ledger.index', [
            'accounts' => $this->grouped($all),
            'account' => $account,
            'path' => $account ? $this->path($account, $all->keyBy('id')) : [],
            'filters' => $filters,
            'ledger' => $account ? $this->ledger->accountLedger($account, $filters['date_from'], $filters['date_to'], $filters['hide_reversed']) : null,
            'ranges' => array_filter([
                'This month' => [now()->startOfMonth()->toDateString(), now()->toDateString()],
                'Last month' => [now()->subMonthNoOverflow()->startOfMonth()->toDateString(), now()->subMonthNoOverflow()->endOfMonth()->toDateString()],
                'This year' => [now()->startOfYear()->toDateString(), now()->toDateString()],
                $year ? $year->name : null => $year ? [$year->start_date->toDateString(), $year->end_date->toDateString()] : null,
            ], fn ($range, $label) => $label && $range, ARRAY_FILTER_USE_BOTH),
        ]);
    }

    /**
     * Accounting › Trial Balance: every account's balance as at a date.
     * Permission: ledger.view (it reads the same ledger).
     */
    public function trialBalance(Request $request)
    {
        $year = FinancialYear::current();
        $asOf = $this->date($request->input('as_of')) ?? now()->toDateString();

        return view('pages.accounting.trial_balance.index', [
            'asOf' => $asOf,
            'includeZero' => $request->boolean('include_zero'),
            'report' => $this->ledger->trialBalance($asOf, $request->boolean('include_zero')),
            'quick' => array_filter([
                'Today' => now()->toDateString(),
                'End of last month' => now()->subMonthNoOverflow()->endOfMonth()->toDateString(),
                'End of last year' => now()->subYear()->endOfYear()->toDateString(),
                $year ? 'End of ' . $year->name : '' => $year?->end_date?->toDateString(),
            ], fn ($date, $label) => $label !== '' && $date, ARRAY_FILTER_USE_BOTH),
        ]);
    }

    /**
     * Accounting › Profit & Loss for a period (default: this financial year
     * to date), optionally beside the previous period or the same period a
     * year earlier.
     */
    public function profitAndLoss(Request $request)
    {
        $year = FinancialYear::current();
        $from = $this->date($request->input('date_from'))
            ?? ($year && $year->start_date->lte(now()) ? $year->start_date->toDateString() : now()->startOfYear()->toDateString());
        $to = $this->date($request->input('date_to')) ?? now()->toDateString();
        if ($from > $to) {
            [$from, $to] = [$to, $from];
        }

        $compare = in_array($request->input('compare'), ['previous', 'last_year'], true) ? $request->input('compare') : null;
        $start = \Illuminate\Support\Carbon::parse($from);
        $end = \Illuminate\Support\Carbon::parse($to);
        $compareRange = match ($compare) {
            'previous' => [$start->copy()->subDays($start->diffInDays($end) + 1)->toDateString(), $start->copy()->subDay()->toDateString()],
            'last_year' => [$start->copy()->subYearNoOverflow()->toDateString(), $end->copy()->subYearNoOverflow()->toDateString()],
            default => null,
        };

        return view('pages.accounting.profit_loss.index', [
            'filters' => ['date_from' => $from, 'date_to' => $to, 'compare' => $compare],
            'report' => $this->ledger->profitAndLoss($from, $to),
            'compareRange' => $compareRange,
            'previous' => $compareRange ? $this->ledger->profitAndLoss(...$compareRange) : null,
            'ranges' => array_filter([
                'This month' => [now()->startOfMonth()->toDateString(), now()->toDateString()],
                'Last month' => [now()->subMonthNoOverflow()->startOfMonth()->toDateString(), now()->subMonthNoOverflow()->endOfMonth()->toDateString()],
                'This quarter' => [now()->firstOfQuarter()->toDateString(), now()->toDateString()],
                'This year' => [now()->startOfYear()->toDateString(), now()->toDateString()],
                $year ? $year->name : '' => $year ? [$year->start_date->toDateString(), min($year->end_date->toDateString(), now()->toDateString())] : null,
            ], fn ($range, $label) => $label !== '' && $range, ARRAY_FILTER_USE_BOTH),
        ]);
    }

    /**
     * Accounting › Balance Sheet as at a date (default today), optionally
     * beside another date.
     */
    public function balanceSheet(Request $request)
    {
        $asOf = $this->date($request->input('as_of')) ?? now()->toDateString();
        $compareTo = $this->date($request->input('compare_to'));
        $current = FinancialYear::current();

        // The compared date first, so accounts it has are listed (at 0) on the main date too.
        $previous = $compareTo ? $this->ledger->balanceSheet($compareTo, $this->yearStart($compareTo)) : null;
        $alsoShow = $previous
            ? collect($previous['sections'])->flatMap(fn ($s) => collect($s->rows)->where('is_parent', false)->map(fn ($r) => $r->account->id))->all()
            : [];

        return view('pages.accounting.balance_sheet.index', [
            'asOf' => $asOf,
            'compareTo' => $compareTo,
            'report' => $this->ledger->balanceSheet($asOf, $this->yearStart($asOf), $alsoShow),
            'previous' => $previous,
            'quick' => array_filter([
                'Today' => now()->toDateString(),
                'End of last month' => now()->subMonthNoOverflow()->endOfMonth()->toDateString(),
                'End of last year' => now()->subYear()->endOfYear()->toDateString(),
                $current ? 'End of ' . $current->name : '' => $current?->end_date?->toDateString(),
            ], fn ($date, $label) => $label !== '' && $date, ARRAY_FILTER_USE_BOTH),
            'compareOptions' => [
                'End of last month' => now()->subMonthNoOverflow()->endOfMonth()->toDateString(),
                'End of last year' => now()->subYear()->endOfYear()->toDateString(),
                'Same day last year' => \Illuminate\Support\Carbon::parse($asOf)->subYearNoOverflow()->toDateString(),
            ],
        ]);
    }

    /** Start of the financial year containing $date (else the calendar year). */
    private function yearStart(string $date): string
    {
        $year = \Illuminate\Support\Facades\Schema::hasTable('financial_years')
            ? FinancialYear::whereDate('start_date', '<=', $date)->whereDate('end_date', '>=', $date)->first()
            : null;

        return $year?->start_date?->toDateString() ?? substr($date, 0, 4) . '-01-01';
    }

    private function date($value): ?string
    {
        try {
            return $value ? \Illuminate\Support\Carbon::parse($value)->toDateString() : null;
        } catch (\Throwable) {
            return null;
        }
    }

    /** Category => accounts, in code order, each with its depth for indenting. */
    private function grouped($accounts)
    {
        $byId = $accounts->keyBy('id');
        $depth = function ($account) use ($byId) {
            $d = 0;
            $seen = [];
            while ($account->parent_id && isset($byId[$account->parent_id]) && !isset($seen[$account->parent_id])) {
                $seen[$account->parent_id] = true;
                $account = $byId[$account->parent_id];
                $d++;
            }
            return $d;
        };

        return $accounts->each(fn ($a) => $a->depth = $depth($a))
            ->groupBy(fn ($a) => $a->category?->name ?? 'Other');
    }

    /** Parents from the top down to the account, for the breadcrumb. */
    private function path(Account $account, $byId): array
    {
        $path = [];
        $seen = [];
        $parent = $byId[$account->parent_id] ?? null;
        while ($parent && !isset($seen[$parent->id])) {
            $seen[$parent->id] = true;
            array_unshift($path, $parent);
            $parent = $byId[$parent->parent_id] ?? null;
        }

        return $path;
    }
}
