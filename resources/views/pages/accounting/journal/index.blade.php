@extends('main')

@section('title', 'Journal Entries')

@section('content')
@include('pages.accounting.chart_of_accounts._styles')
@include('pages.accounting.journal._styles')
@php
    $canCreate = auth()->user()?->hasPermission('journal.create');
    $tag = fn ($entry) => match (true) {
        $entry->isManual() => ['Manual', 'manual', 'bi-pencil-square'],
        $entry->source_type === \App\Models\JournalEntry::REVERSAL => ['Reversal', 'reversal', 'bi-arrow-counterclockwise'],
        default => [$entry->sourceLabel(), 'auto', 'bi-lightning-charge'],
    };
@endphp
<div class="coa je">

    {{-- ================= Header ================= --}}
    <div class="coa-hero">
        <div class="d-flex flex-wrap align-items-center gap-3">
            <div class="flex-grow-1">
                <div class="eyebrow"><i class="bi bi-journal-text me-1"></i> Accounting</div>
                <h2>Journal Entries</h2>
                <p>The general ledger: every money movement, recorded as equal debits and credits. Sales, purchases, payments and expenses post here automatically; anything else is entered by hand.</p>
            </div>
            <div class="d-flex flex-wrap gap-2">
                <a href="{{ route('accounting.posting.index') }}" class="btn btn-hero-ghost"><i class="bi bi-gear-wide-connected me-1"></i> Posting Settings</a>
                @if($canCreate)
                    <a href="{{ route('accounting.journal.create') }}" class="btn btn-hero"><i class="bi bi-plus-lg me-1"></i> New Journal Entry</a>
                @endif
            </div>
        </div>
    </div>

    {{-- ================= Stats ================= --}}
    <div class="row g-3 mb-4">
        @foreach([
            ['Entries in period', number_format($stats['count']), 'bi-journal-text', '#2563eb'],
            ['Amount posted (TZS)', number_format($stats['total']), 'bi-cash-stack', '#831619'],
            ['Manual entries', number_format($stats['manual']), 'bi-pencil-square', '#0891b2'],
            ['Reversed', number_format($stats['reversed']), 'bi-arrow-counterclockwise', '#d97706'],
        ] as [$label, $value, $icon, $color])
            <div class="col-6 col-xl-3">
                <div class="coa-stat">
                    <div class="icon" style="background:color-mix(in srgb, {{ $color }} 11%, transparent);color:{{ $color }}"><i class="bi {{ $icon }}"></i></div>
                    <div>
                        <div class="label">{{ $label }}</div>
                        <div class="value">{{ $value }}</div>
                    </div>
                </div>
            </div>
        @endforeach
    </div>

    {{-- ================= Filters ================= --}}
    <form method="GET" action="{{ route('accounting.journal.index') }}" class="je-filter row g-2 align-items-end mb-3">
        <div class="col-6 col-lg-2">
            <label class="form-label" for="fFrom">From</label>
            <input type="date" name="date_from" id="fFrom" class="form-control" value="{{ $filters['date_from'] }}">
        </div>
        <div class="col-6 col-lg-2">
            <label class="form-label" for="fTo">To</label>
            <input type="date" name="date_to" id="fTo" class="form-control" value="{{ $filters['date_to'] }}">
        </div>
        <div class="col-12 col-lg-3">
            <label class="form-label" for="fSearch">Search</label>
            <div class="coa-search">
                <i class="bi bi-search"></i>
                <input type="search" name="search" id="fSearch" class="form-control" value="{{ $filters['search'] }}" placeholder="Number, description or reference">
            </div>
        </div>
        <div class="col-6 col-lg-2">
            <label class="form-label" for="fSource">Source</label>
            <select name="source" id="fSource" class="form-select">
                <option value="">All</option>
                <option value="manual" @selected($filters['source'] === 'manual')>Manual</option>
                <option value="automatic" @selected($filters['source'] === 'automatic')>All automatic</option>
                @foreach($automaticTypes as $type => $title)
                    <option value="{{ $type }}" @selected($filters['source'] === $type)>{{ $title }}</option>
                @endforeach
                <option value="reversal" @selected($filters['source'] === 'reversal')>Reversals</option>
            </select>
        </div>
        <div class="col-6 col-lg-1">
            <label class="form-label" for="fStatus">Status</label>
            <select name="status" id="fStatus" class="form-select">
                <option value="">All</option>
                <option value="posted" @selected($filters['status'] === 'posted')>Posted</option>
                <option value="reversed" @selected($filters['status'] === 'reversed')>Reversed</option>
            </select>
        </div>
        <div class="col-12 col-lg-2 d-flex gap-2">
            <button type="submit" class="btn btn-coa flex-grow-1 text-nowrap"><i class="bi bi-funnel me-1"></i> Filter</button>
            <a href="{{ route('accounting.journal.index') }}" class="btn coa-btn-soft" title="Reset filters" aria-label="Reset filters"><i class="bi bi-arrow-counterclockwise"></i></a>
        </div>
    </form>

    {{-- ================= List ================= --}}
    <div class="coa-section">
        <div class="table-responsive">
            <table class="table coa-table align-middle">
                <thead>
                    <tr>
                        <th>Entry</th>
                        <th>Date</th>
                        <th>Description</th>
                        <th>Source</th>
                        <th class="text-end">Amount (TZS)</th>
                        <th class="text-end">Status</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse($entries as $entry)
                        @php [$tagText, $tagClass, $tagIcon] = $tag($entry); $url = route('accounting.journal.show', $entry); @endphp
                        <tr class="je-row {{ $entry->status === 'reversed' ? 'is-reversed' : '' }}" data-href="{{ $url }}">
                            <td><a href="{{ $url }}" class="je-num">{{ $entry->entry_number }}</a></td>
                            <td class="text-nowrap">{{ $entry->entry_date->format('d M Y') }}</td>
                            <td class="min-w-0">
                                <div class="fw-semibold">{{ $entry->description }}</div>
                                <div class="je-sub">
                                    {{ $entry->lines_count }} lines
                                    @if($entry->reference) · Ref {{ $entry->reference }} @endif
                                    · {{ $entry->creatorName() }}
                                </div>
                            </td>
                            <td><span class="je-tag {{ $tagClass }}"><i class="bi {{ $tagIcon }}"></i> {{ $tagText }}</span></td>
                            <td class="text-end je-amount">{{ number_format($entry->total, 2) }}</td>
                            <td class="text-end">
                                <span class="coa-status {{ $entry->status === 'posted' ? 'on' : '' }}"><span class="dot"></span>{{ ucfirst($entry->status) }}</span>
                            </td>
                        </tr>
                    @empty
                        <tr><td colspan="6">
                            <div class="coa-empty">
                                <i class="bi bi-journal"></i>
                                <div class="fw-semibold">No journal entries in this period</div>
                                <small>Entries appear here as sales, purchases, payments and expenses are posted, or when one is entered by hand.</small>
                            </div>
                        </td></tr>
                    @endforelse
                </tbody>
            </table>
        </div>
        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 px-3 py-3 border-top">
            <div class="je-sub">Showing {{ $entries->firstItem() ?? 0 }} to {{ $entries->lastItem() ?? 0 }} of {{ number_format($entries->total()) }} entries</div>
            @if($entries->hasPages())<div class="je-pager">{{ $entries->onEachSide(1)->links('pagination::bootstrap-5') }}</div>@endif
        </div>
    </div>
</div>
@endsection

@push('scripts')
<script>
document.querySelectorAll('.je-row[data-href]').forEach(function (row) {
    row.addEventListener('click', function (e) {
        if (e.target.closest('a, button')) return;
        window.location.href = row.dataset.href;
    });
});
</script>
@endpush
