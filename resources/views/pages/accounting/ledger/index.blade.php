@extends('main')

@section('title', $account ? 'Ledger · ' . $account->code . ' ' . $account->name : 'Account Ledger')

@section('content')
@include('pages.accounting.chart_of_accounts._styles')
@include('pages.accounting.journal._styles')
@php
    // Balances read the way the account normally runs; one running the other way is in brackets.
    $amount = fn ($value) => $value < 0
        ? '<span class="text-danger">(' . number_format(abs($value), 2) . ')</span>'
        : number_format($value, 2);
    $from = date('d M Y', strtotime($filters['date_from']));
    $to = date('d M Y', strtotime($filters['date_to']));
    $isParent = $account?->is_parent;
    $cols = $isParent ? 7 : 6;
    $query = fn (array $extra) => route('accounting.ledger.index', array_filter(array_merge([
        'account' => $filters['account'], 'date_from' => $filters['date_from'], 'date_to' => $filters['date_to'],
        'hide_reversed' => $filters['hide_reversed'] ? 1 : null,
    ], $extra), fn ($v) => $v !== null && $v !== ''));
@endphp
<div class="coa je ledger">

    {{-- ================= Header ================= --}}
    <div class="coa-hero">
        <div class="d-flex flex-wrap align-items-center gap-3">
            <div class="flex-grow-1">
                <div class="eyebrow"><i class="bi bi-book me-1"></i> Accounting</div>
                <h2>Account Ledger</h2>
                <p>Every transaction posted to one account, with its running balance. Choose a parent account to see all the accounts under it together.</p>
            </div>
            <div class="d-flex flex-wrap gap-2 d-print-none">
                <a href="{{ route('accounting.accounts.index') }}" class="btn btn-hero-ghost"><i class="bi bi-journal-bookmark me-1"></i> Chart of Accounts</a>
                @if($account)
                    <button type="button" class="btn btn-hero" onclick="window.print()"><i class="bi bi-printer me-1"></i> Print</button>
                @endif
            </div>
        </div>
    </div>

    {{-- ================= Filters ================= --}}
    <form method="GET" action="{{ route('accounting.ledger.index') }}" class="je-filter mb-3 d-print-none" id="ledgerForm">
        <div class="row g-2 align-items-end">
            <div class="col-12 col-lg-5">
                <label class="form-label" for="ledgerAccount">Account</label>
                <select name="account" id="ledgerAccount" class="form-select" required>
                    <option value="">Choose an account…</option>
                    @foreach($accounts as $group => $groupAccounts)
                        <optgroup label="{{ $group }}">
                            @foreach($groupAccounts as $item)
                                <option value="{{ $item->id }}" @selected($filters['account'] === $item->id)>{{ str_repeat('  ', $item->depth) }}{{ $item->code }} · {{ $item->name }}{{ $item->is_parent ? '  (all accounts under it)' : '' }}{{ $item->isActive() ? '' : ' (inactive)' }}</option>
                            @endforeach
                        </optgroup>
                    @endforeach
                </select>
            </div>
            <div class="col-6 col-lg-2">
                <label class="form-label" for="lFrom">From</label>
                <input type="date" name="date_from" id="lFrom" class="form-control" value="{{ $filters['date_from'] }}">
            </div>
            <div class="col-6 col-lg-2">
                <label class="form-label" for="lTo">To</label>
                <input type="date" name="date_to" id="lTo" class="form-control" value="{{ $filters['date_to'] }}">
            </div>
            <div class="col-12 col-lg-3 d-flex gap-2">
                <button type="submit" class="btn btn-coa flex-grow-1 text-nowrap"><i class="bi bi-search me-1"></i> View ledger</button>
                <a href="{{ route('accounting.ledger.index') }}" class="btn coa-btn-soft" title="Reset" aria-label="Reset"><i class="bi bi-arrow-counterclockwise"></i></a>
            </div>
        </div>
        <div class="d-flex flex-wrap align-items-center gap-2 mt-3">
            <span class="je-sub me-1">Quick range:</span>
            @foreach($ranges as $label => [$rFrom, $rTo])
                <button type="button" class="coa-pill border-0 js-range {{ $filters['date_from'] === $rFrom && $filters['date_to'] === $rTo ? 'active' : '' }}"
                        data-from="{{ $rFrom }}" data-to="{{ $rTo }}">{{ $label }}</button>
            @endforeach
            <div class="form-check form-switch ms-lg-auto mb-0">
                <input class="form-check-input" type="checkbox" role="switch" name="hide_reversed" value="1" id="hideReversed" @checked($filters['hide_reversed'])>
                <label class="form-check-label small" for="hideReversed">Hide reversed entries and their reversals</label>
            </div>
        </div>
    </form>

    @if(!$account)
        <div class="coa-section">
            <div class="coa-empty py-5">
                <i class="bi bi-book"></i>
                <div class="fw-semibold">Choose an account to see its ledger</div>
                <small>Pick a parent account (such as Mobile Money) to see all the accounts under it together.</small>
            </div>
        </div>
    @else
        {{-- ================= Account card ================= --}}
        <div class="ledger-head mb-3">
            <div class="min-w-0">
                <div class="je-sub">
                    {{ $account->category?->name }}
                    @foreach($path as $parent)
                        <i class="bi bi-chevron-right mx-1" style="font-size:10px"></i>
                        <a href="{{ $query(['account' => $parent->id, 'page' => null]) }}" class="text-reset">{{ $parent->name }}</a>
                    @endforeach
                </div>
                <h5 class="mb-1 fw-bold">{{ $account->code }} · {{ $account->name }}</h5>
                <div class="je-sub">
                    {{ ucfirst($ledger['normal']) }}-balance account
                    @if($isParent) · all accounts under it @endif
                    · {{ $from }} – {{ $to }}
                    · {{ number_format($ledger['count']) }} {{ Str::plural('line', $ledger['count']) }}
                    @if(!$account->isActive()) · <span class="text-danger">Inactive</span> @endif
                </div>
            </div>
        </div>

        <div class="row g-3 mb-4">
            @foreach([
                ['Opening balance', $ledger['opening'], 'bi-box-arrow-in-right', '#64748b'],
                ['Debits', $ledger['debit'], 'bi-plus-circle', '#15803d'],
                ['Credits', $ledger['credit'], 'bi-dash-circle', '#b91c1c'],
                ['Closing balance', $ledger['closing'], 'bi-box-arrow-right', '#831619'],
            ] as [$label, $value, $icon, $color])
                <div class="col-6 col-xl-3">
                    <div class="coa-stat">
                        <div class="icon" style="background:color-mix(in srgb, {{ $color }} 11%, transparent);color:{{ $color }}"><i class="bi {{ $icon }}"></i></div>
                        <div class="min-w-0">
                            <div class="label">{{ $label }}</div>
                            <div class="value" style="font-size:20px">{!! $amount($value) !!}</div>
                        </div>
                    </div>
                </div>
            @endforeach
        </div>

        {{-- ================= Lines ================= --}}
        <div class="coa-section">
            <div class="table-responsive">
                <table class="table coa-table align-middle">
                    <thead>
                        <tr>
                            <th>Date</th>
                            <th>Entry</th>
                            <th>Description</th>
                            @if($isParent)<th>Account</th>@endif
                            <th class="text-end">Debit</th>
                            <th class="text-end">Credit</th>
                            <th class="text-end">Balance</th>
                        </tr>
                    </thead>
                    <tbody>
                        @if($ledger['lines']->onFirstPage())
                            <tr class="ledger-edge">
                                <td class="text-nowrap">{{ $from }}</td>
                                <td colspan="{{ $cols - 2 }}" class="fst-italic">Opening balance</td>
                                <td class="text-end je-amount">{!! $amount($ledger['opening']) !!}</td>
                            </tr>
                        @endif
                        @forelse($ledger['lines'] as $line)
                            <tr class="{{ $line->status === 'reversed' ? 'ledger-reversed' : '' }}">
                                <td class="text-nowrap">{{ \Illuminate\Support\Carbon::parse($line->entry_date)->format('d M Y') }}</td>
                                <td class="text-nowrap">
                                    <a href="{{ route('accounting.journal.show', $line->journal_entry_id) }}" class="je-num">{{ $line->entry_number }}</a>
                                </td>
                                <td class="min-w-0">
                                    <div>{{ $line->description }}</div>
                                    <div class="je-sub">
                                        {{ (new \App\Models\JournalEntry(['source_type' => $line->source_type]))->sourceLabel() }}
                                        @if($line->memo) · {{ $line->memo }} @endif
                                        @if($line->reference) · Ref {{ $line->reference }} @endif
                                        @if($line->status === 'reversed') · <span class="je-tag reversal py-0">Reversed</span> @endif
                                    </div>
                                </td>
                                @if($isParent)
                                    <td class="small text-nowrap">
                                        <a href="{{ $query(['account' => $line->account_id, 'page' => null]) }}" class="text-reset">{{ $line->account?->code }} · {{ $line->account?->name }}</a>
                                    </td>
                                @endif
                                <td class="text-end je-amount je-dr">{{ $line->debit > 0 ? number_format($line->debit, 2) : '' }}</td>
                                <td class="text-end je-amount je-cr">{{ $line->credit > 0 ? number_format($line->credit, 2) : '' }}</td>
                                <td class="text-end je-amount">{!! $amount($line->running_balance) !!}</td>
                            </tr>
                        @empty
                            <tr><td colspan="{{ $cols }}"><div class="coa-empty">No transactions in this period.</div></td></tr>
                        @endforelse
                    </tbody>
                    @if($ledger['lines']->onLastPage())
                        <tfoot>
                            <tr class="ledger-edge fw-bold">
                                <td colspan="{{ $cols - 3 }}">Closing balance · {{ $to }}</td>
                                <td class="text-end je-amount">{{ number_format($ledger['debit'], 2) }}</td>
                                <td class="text-end je-amount">{{ number_format($ledger['credit'], 2) }}</td>
                                <td class="text-end je-amount">{!! $amount($ledger['closing']) !!}</td>
                            </tr>
                        </tfoot>
                    @endif
                </table>
            </div>
            @if($ledger['lines']->hasPages())
                <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 px-3 py-3 border-top d-print-none">
                    <div class="je-sub">Lines {{ $ledger['lines']->firstItem() }}–{{ $ledger['lines']->lastItem() }} of {{ number_format($ledger['lines']->total()) }}</div>
                    <div class="je-pager">{{ $ledger['lines']->onEachSide(1)->links('pagination::bootstrap-5') }}</div>
                </div>
            @endif
        </div>
    @endif
</div>
@endsection

@push('styles')
<style>
.ledger-head { background: var(--coa-card); border: 1px solid var(--coa-border); border-left: 3px solid var(--coa-brand); border-radius: var(--coa-radius); padding: 14px 18px; }
.ledger .ledger-edge td { background: var(--bs-tertiary-bg); color: var(--bs-body-color); }
.ledger .ledger-reversed td { color: var(--coa-muted); }
.ledger .js-range { cursor: pointer; }
.ledger .js-range.active, .ledger .js-range:hover { background: rgba(131, 22, 25, .1); color: var(--coa-brand); }
@media print {
    .ledger .coa-hero p, .ledger .coa-stat:hover { display: none; }
    .ledger .coa-section, .ledger .coa-stat, .ledger-head { break-inside: avoid; box-shadow: none; }
}
</style>
@endpush

@push('scripts')
<script>
(function () {
    var form = document.getElementById('ledgerForm');
    if (!form) return;
    form.querySelectorAll('.js-range').forEach(function (button) {
        button.addEventListener('click', function () {
            document.getElementById('lFrom').value = button.dataset.from;
            document.getElementById('lTo').value = button.dataset.to;
            if (document.getElementById('ledgerAccount').value) form.submit();
            else form.querySelectorAll('.js-range').forEach(function (b) { b.classList.toggle('active', b === button); });
        });
    });
    // Choosing an account or switching the toggle shows the ledger straight away.
    document.getElementById('ledgerAccount').addEventListener('change', function () { if (this.value) form.submit(); });
    document.getElementById('hideReversed').addEventListener('change', function () {
        if (document.getElementById('ledgerAccount').value) form.submit();
    });
})();
</script>
@endpush
