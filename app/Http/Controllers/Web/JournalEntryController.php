<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\Account;
use App\Models\JournalEntry;
use App\Services\Accounting\AutoPosting;
use App\Services\Accounting\JournalService;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;

/**
 * Accounting › Journal Entries: the general ledger list, entries keyed in
 * by hand, and reversing a manual entry that was wrong. Automatic entries
 * are corrected at their source (the sale, purchase…), not here.
 * Permissions: journal.view, journal.create.
 */
class JournalEntryController extends Controller
{
    public function __construct(private JournalService $journal)
    {
    }

    public function index(Request $request)
    {
        $filters = [
            'date_from' => $request->input('date_from', now()->startOfMonth()->toDateString()),
            'date_to' => $request->input('date_to', now()->toDateString()),
            'search' => trim((string) $request->input('search')),
            'source' => $request->input('source'),
            'status' => in_array($request->input('status'), [JournalEntry::POSTED, JournalEntry::REVERSED], true) ? $request->input('status') : null,
        ];

        $period = JournalEntry::query()
            ->whereDate('entry_date', '>=', $filters['date_from'])
            ->whereDate('entry_date', '<=', $filters['date_to']);

        $entries = (clone $period)
            ->with('creator')
            ->withCount('lines')
            ->when($filters['search'] !== '', fn ($query) => $query->where(fn ($q) => $q
                ->where('entry_number', 'like', "%{$filters['search']}%")
                ->orWhere('description', 'like', "%{$filters['search']}%")
                ->orWhere('reference', 'like', "%{$filters['search']}%")))
            ->when($filters['source'] === 'manual', fn ($query) => $query->where('source_type', JournalEntry::MANUAL))
            ->when($filters['source'] === 'reversal', fn ($query) => $query->where('source_type', JournalEntry::REVERSAL))
            ->when($filters['source'] === 'automatic', fn ($query) => $query->whereNotIn('source_type', [JournalEntry::MANUAL, JournalEntry::REVERSAL]))
            ->when(in_array($filters['source'], array_column(AutoPosting::SOURCES, 'type'), true), fn ($query) => $query->where('source_type', $filters['source']))
            ->when($filters['status'], fn ($query, $status) => $query->where('status', $status))
            ->orderByDesc('entry_date')
            ->orderByDesc('id')
            ->paginate(15)
            ->withQueryString();

        return view('pages.accounting.journal.index', [
            'entries' => $entries,
            'filters' => $filters,
            'automaticTypes' => collect(AutoPosting::SOURCES)->mapWithKeys(fn ($s) => [$s['type'] => $s['title']]),
            'stats' => [
                'count' => (clone $period)->count(),
                'total' => (float) (clone $period)->where('status', JournalEntry::POSTED)->where('source_type', '!=', JournalEntry::REVERSAL)->sum('total'),
                'manual' => (clone $period)->where('source_type', JournalEntry::MANUAL)->count(),
                'reversed' => (clone $period)->where('status', JournalEntry::REVERSED)->count(),
            ],
        ]);
    }

    public function create()
    {
        return view('pages.accounting.journal.create', [
            'accounts' => $this->postableAccounts(),
        ]);
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'entry_date' => ['required', 'date'],
            'description' => ['required', 'string', 'max:255'],
            'reference' => ['nullable', 'string', 'max:100'],
            'lines' => ['required', 'array', 'min:2'],
            'lines.*.account_id' => ['nullable', 'integer'],
            'lines.*.debit' => ['nullable', 'numeric', 'min:0'],
            'lines.*.credit' => ['nullable', 'numeric', 'min:0'],
            'lines.*.memo' => ['nullable', 'string', 'max:255'],
        ], [
            'lines.min' => 'An entry needs at least two lines: one debit and one credit.',
        ]);

        $entry = $this->journal->post([
            'entry_date' => $data['entry_date'],
            'description' => $data['description'],
            'reference' => $data['reference'] ?? null,
            'source_type' => JournalEntry::MANUAL,
        ], $data['lines'], manual: true);

        return redirect()->route('accounting.journal.show', $entry)
            ->with('success', 'Journal entry ' . $entry->entry_number . ' posted.');
    }

    public function show(JournalEntry $entry)
    {
        $entry->load(['lines.account.category', 'creator', 'reversalOf', 'reversedBy', 'shop']);

        return view('pages.accounting.journal.show', [
            'entry' => $entry,
            'sourceUrl' => match (true) {
                !$entry->source_id => null,
                $entry->source_type === 'sale' => route('admin.sales.show', $entry->source_id),
                $entry->source_type === \App\Models\SalaryPayment::SOURCE => ($salary = \App\Models\SalaryPayment::find($entry->source_id))
                    ? route('hr.salaries.index', ['period' => $salary->period]) : null,
                default => null,
            },
        ]);
    }

    public function reverse(Request $request, JournalEntry $entry)
    {
        $data = $request->validate([
            'reversal_date' => ['required', 'date', 'after_or_equal:' . $entry->entry_date->toDateString()],
            'reason' => ['required', 'string', 'max:255'],
        ], [
            'reason.required' => 'Give the reason for reversing this entry.',
            'reversal_date.after_or_equal' => 'The reversal cannot be dated before the entry it reverses.',
        ]);

        if (!$entry->isManual()) {
            throw ValidationException::withMessages(['reason' => 'Only manual entries can be reversed here. An automatic entry is corrected by changing its sale, purchase, payment or expense.']);
        }

        $reversal = $this->journal->reverse($entry, $data['reversal_date'], $data['reason']);

        return redirect()->route('accounting.journal.show', $reversal)
            ->with('success', $entry->entry_number . ' reversed by ' . $reversal->entry_number . '.');
    }

    /** Child accounts a user may post to by hand, grouped by category. */
    private function postableAccounts()
    {
        return Account::with('category')
            ->where('is_parent', false)
            ->where('status', 'active')
            ->where('allow_manual_posting', true)
            ->orderBy('code')
            ->get()
            ->groupBy(fn ($account) => $account->category?->name ?? 'Other');
    }
}
