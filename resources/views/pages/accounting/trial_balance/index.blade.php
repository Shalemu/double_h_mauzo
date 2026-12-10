@extends('main')

@section('title', 'Trial Balance')

@section('content')
@include('pages.accounting.chart_of_accounts._styles')
@include('pages.accounting.journal._styles')
@php
    $sections = $report['sections'];
    $balanced = abs($report['debit'] - $report['credit']) < 0.005;
    $money = fn ($value) => $value > 0 ? number_format($value, 2) : '';
    $asOfLabel = date('d M Y', strtotime($asOf));
    $ledgerLink = fn ($accountId) => route('accounting.ledger.index', ['account' => $accountId, 'date_from' => '2000-01-01', 'date_to' => $asOf]);
@endphp
<div class="coa je tb">

    {{-- ================= Header ================= --}}
    <div class="coa-hero">
        <div class="d-flex flex-wrap align-items-center gap-3">
            <div class="flex-grow-1">
                <div class="eyebrow"><i class="bi bi-clipboard-data me-1"></i> Accounting</div>
                <h2>Trial Balance</h2>
                <p>The balance of every account as at {{ $asOfLabel }}. Total debits must equal total credits; if they do, the books are in balance.</p>
            </div>
            <div class="d-flex flex-wrap gap-2 d-print-none">
                <a href="{{ route('accounting.ledger.index') }}" class="btn btn-hero-ghost"><i class="bi bi-book me-1"></i> Account Ledger</a>
                <button type="button" class="btn btn-hero" onclick="window.print()"><i class="bi bi-printer me-1"></i> Print</button>
            </div>
        </div>
    </div>

    {{-- ================= Filters ================= --}}
    <form method="GET" action="{{ route('accounting.ledger.trial-balance') }}" class="je-filter mb-3 d-print-none" id="tbForm">
        <div class="d-flex flex-wrap align-items-end gap-3">
            <div>
                <label class="form-label" for="asOf">As at</label>
                <input type="date" name="as_of" id="asOf" class="form-control" value="{{ $asOf }}" style="min-width:180px">
            </div>
            <button type="submit" class="btn btn-coa"><i class="bi bi-search me-1"></i> View</button>
            <div class="d-flex flex-wrap align-items-center gap-2 pb-1">
                @foreach($quick as $label => $date)
                    <button type="button" class="coa-pill border-0 js-asof {{ $asOf === $date ? 'active' : '' }}" data-date="{{ $date }}">{{ $label }}</button>
                @endforeach
            </div>
            <div class="form-check form-switch ms-lg-auto mb-0 pb-2">
                <input class="form-check-input" type="checkbox" role="switch" name="include_zero" value="1" id="includeZero" @checked($includeZero)>
                <label class="form-check-label small" for="includeZero">Show accounts with nothing posted</label>
            </div>
        </div>
    </form>

    {{-- ================= Summary ================= --}}
    <div class="row g-3 mb-4">
        <div class="col-6 col-xl-3">
            <div class="coa-stat">
                <div class="icon" style="background:rgba(21,128,61,.1);color:#15803d"><i class="bi bi-plus-circle"></i></div>
                <div><div class="label">Total debits</div><div class="value" style="font-size:20px">{{ number_format($report['debit'], 2) }}</div></div>
            </div>
        </div>
        <div class="col-6 col-xl-3">
            <div class="coa-stat">
                <div class="icon" style="background:rgba(185,28,28,.09);color:#b91c1c"><i class="bi bi-dash-circle"></i></div>
                <div><div class="label">Total credits</div><div class="value" style="font-size:20px">{{ number_format($report['credit'], 2) }}</div></div>
            </div>
        </div>
        <div class="col-6 col-xl-3">
            <div class="coa-stat">
                <div class="icon" style="background:rgba(37,99,235,.1);color:#2563eb"><i class="bi bi-list-check"></i></div>
                <div><div class="label">Accounts with postings</div><div class="value" style="font-size:20px">{{ number_format($report['accounts']) }}</div></div>
            </div>
        </div>
        <div class="col-6 col-xl-3">
            <div class="coa-stat tb-status {{ $sections ? ($balanced ? 'ok' : 'bad') : '' }}">
                <div class="icon"><i class="bi {{ !$sections ? 'bi-dash-circle' : ($balanced ? 'bi-check2-circle' : 'bi-exclamation-triangle') }}"></i></div>
                <div>
                    <div class="label">Status</div>
                    <div class="value" style="font-size:18px">
                        @if(!$sections) Nothing posted
                        @elseif($balanced) Balanced
                        @else Out by {{ number_format(abs($report['debit'] - $report['credit']), 2) }}
                        @endif
                    </div>
                </div>
            </div>
        </div>
    </div>

    {{-- ================= Report ================= --}}
    <div class="coa-section">
        <div class="coa-section-head d-print-none">
            <div class="icon" style="background:rgba(131,22,25,.09);color:#831619"><i class="bi bi-diagram-3"></i></div>
            <div class="flex-grow-1">
                <h6>As at {{ $asOfLabel }}</h6>
                <p>Click a parent row to fold it; click an account to open its ledger up to this date.</p>
            </div>
            @if($sections)
                <div class="coa-seg">
                    <button type="button" id="tbExpand" class="active">Expand all</button>
                    <button type="button" id="tbCollapse">Top level only</button>
                </div>
            @endif
        </div>
        <div class="d-none d-print-block px-3 pt-3 fw-bold">{{ \App\Models\Setting::businessName() }} · Trial Balance as at {{ $asOfLabel }}</div>

        @if(!$sections)
            <div class="coa-empty py-5">
                <i class="bi bi-clipboard-data"></i>
                <div class="fw-semibold">Nothing posted up to {{ $asOfLabel }}</div>
                <small>Balances appear once journal entries are posted: switch on <a href="{{ route('accounting.posting.index') }}">automatic posting</a> or add a <a href="{{ route('accounting.journal.create') }}">journal entry</a>.</small>
            </div>
        @else
            <div class="table-responsive">
                <table class="table coa-table tb-table align-middle">
                    <thead>
                        <tr>
                            <th style="width:150px">Code</th>
                            <th>Account</th>
                            <th class="text-end" style="width:190px">Debit (TZS)</th>
                            <th class="text-end" style="width:190px">Credit (TZS)</th>
                        </tr>
                    </thead>
                    @foreach($sections as $section)
                        @php $theme = $section->category->theme(); @endphp
                        <tbody style="--cat-color: {{ $theme['color'] }}; --cat-soft: {{ $theme['soft'] }}">
                            <tr class="tb-category">
                                <td><span class="cat-code-pill">{{ $section->category->code }}</span></td>
                                <td colspan="3"><i class="bi {{ $theme['icon'] }} me-2"></i>{{ $section->category->name }}</td>
                            </tr>
                            @foreach($section->rows as $row)
                                @php $a = $row->account; @endphp
                                <tr class="{{ $row->is_parent ? 'tb-parent' : 'tb-child' }}"
                                    data-id="{{ $a->id }}" data-ancestors="{{ implode(' ', $row->ancestors) }}" data-depth="{{ $row->depth }}"
                                    @if($row->is_parent) data-toggle-row @endif>
                                    <td class="text-nowrap">
                                        <span class="coa-indent" style="--depth:{{ $row->depth }}"></span>
                                        @if($row->is_parent)<i class="bi bi-chevron-down coa-chevron me-1"></i>@endif
                                        <span class="coa-code">{{ $a->code }}</span>
                                    </td>
                                    <td>
                                        <span class="coa-indent" style="--depth:{{ $row->depth }}"></span>
                                        @if($row->depth > 0)<span class="coa-branch"></span>@endif
                                        @if($row->is_parent)
                                            <i class="bi bi-folder2-open me-1 coa-folder"></i>
                                            <a href="{{ $ledgerLink($a->id) }}" class="fw-bold text-reset">{{ $a->name }}</a>
                                            <span class="je-sub ms-1">· {{ $row->count }} {{ Str::plural('account', $row->count) }}</span>
                                        @else
                                            <a href="{{ $ledgerLink($a->id) }}" class="tb-link">{{ $a->name }}</a>
                                            @if(!$row->active)<span class="je-sub ms-1">· nothing posted</span>@endif
                                            @if(!$a->isActive())<span class="je-sub ms-1 text-danger">· inactive</span>@endif
                                        @endif
                                    </td>
                                    <td class="text-end je-amount {{ $row->is_parent ? '' : 'fw-normal' }}">{{ $money($row->debit) }}</td>
                                    <td class="text-end je-amount {{ $row->is_parent ? '' : 'fw-normal' }}">{{ $money($row->credit) }}</td>
                                </tr>
                            @endforeach
                            <tr class="tb-subtotal">
                                <td></td>
                                <td>Total {{ $section->category->name }}
                                    <span class="je-sub ms-1">· net {{ number_format(abs($section->net), 2) }} {{ $section->net >= 0 ? 'Dr' : 'Cr' }}</span>
                                </td>
                                <td class="text-end je-amount">{{ number_format($section->debit, 2) }}</td>
                                <td class="text-end je-amount">{{ number_format($section->credit, 2) }}</td>
                            </tr>
                        </tbody>
                    @endforeach
                    <tfoot>
                        <tr class="tb-total {{ $balanced ? '' : 'bad' }}">
                            <td colspan="2">
                                Total
                                @if($balanced)
                                    <span class="tb-badge ms-2"><i class="bi bi-check-circle"></i> Balanced</span>
                                @else
                                    <span class="tb-badge ms-2"><i class="bi bi-exclamation-triangle"></i> Out by {{ number_format(abs($report['debit'] - $report['credit']), 2) }}</span>
                                @endif
                            </td>
                            <td class="text-end je-amount">{{ number_format($report['debit'], 2) }}</td>
                            <td class="text-end je-amount">{{ number_format($report['credit'], 2) }}</td>
                        </tr>
                    </tfoot>
                </table>
            </div>
            <div class="px-3 py-3 border-top je-sub d-print-none">
                <i class="bi bi-info-circle me-1"></i>
                Each account shows its balance on the side it runs: debit for assets and expenses, credit for liabilities, equity and income. A parent row shows the net of everything under it.
            </div>
        @endif
    </div>
</div>
@endsection

@push('styles')
<style>
.tb .tb-status .icon { background: var(--bs-secondary-bg); color: var(--coa-muted); }
.tb .tb-status.ok .icon { background: rgba(22, 163, 74, .12); color: #15803d; }
.tb .tb-status.ok .value { color: #15803d; }
.tb .tb-status.bad .icon { background: rgba(220, 38, 38, .1); color: #b91c1c; }
.tb .tb-status.bad .value { color: #b91c1c; }
.tb .js-asof { cursor: pointer; }
.tb .js-asof.active, .tb .js-asof:hover { background: rgba(131, 22, 25, .1); color: var(--coa-brand); }
.tb-table .tb-category td { background: var(--cat-soft); color: var(--cat-color); font-weight: 800; text-transform: uppercase; letter-spacing: .04em; font-size: 13px; border-top: 1px solid var(--coa-border); }
.tb-table .cat-code-pill { font-size: 12px; font-weight: 700; color: var(--cat-color); background: var(--coa-card); padding: 2px 8px; border-radius: 6px; }
.tb-table .tb-parent { cursor: pointer; background: color-mix(in srgb, var(--cat-soft) 35%, transparent); }
.tb-table .tb-parent:hover { background: var(--cat-soft); }
.tb-table .tb-parent .coa-code { color: var(--cat-color); }
.tb-table .tb-child:hover { background: var(--bs-tertiary-bg); }
.tb-table .tb-link { color: var(--bs-body-color); text-decoration: none; }
.tb-table .tb-link:hover { color: var(--coa-brand); text-decoration: underline; }
.tb-table tr.is-folded .coa-chevron { transform: rotate(-90deg); }
.tb-table .tb-subtotal td { font-weight: 700; border-bottom: 2px solid var(--coa-border); background: var(--bs-tertiary-bg); }
.tb-table .tb-total td { background: var(--coa-brand); color: #fff; font-weight: 800; font-size: 15px; padding-top: 14px; padding-bottom: 14px; border: 0; }
.tb-table .tb-total.bad td { background: #b91c1c; }
.tb-table .tb-badge { display: inline-flex; align-items: center; gap: 5px; font-size: 12px; font-weight: 700; padding: 3px 10px; border-radius: 999px; background: rgba(255, 255, 255, .18); }
@media print {
    .tb .coa-hero, .tb .row.g-3 { display: none !important; }
    .tb-table tr { display: table-row !important; }
    .tb-table .tb-total td { -webkit-print-color-adjust: exact; print-color-adjust: exact; }
}
</style>
@endpush

@push('scripts')
<script>
(function () {
    var form = document.getElementById('tbForm');
    form.querySelectorAll('.js-asof').forEach(function (button) {
        button.addEventListener('click', function () {
            document.getElementById('asOf').value = button.dataset.date;
            form.submit();
        });
    });
    document.getElementById('includeZero').addEventListener('change', function () { form.submit(); });

    // Fold / unfold parent rows (a row is hidden when any of its ancestors is folded).
    var folded = new Set();
    var rows = Array.prototype.slice.call(document.querySelectorAll('.tb-table tr[data-id]'));
    function apply() {
        rows.forEach(function (row) {
            var ancestors = row.dataset.ancestors ? row.dataset.ancestors.split(' ') : [];
            row.style.display = ancestors.some(function (id) { return folded.has(id); }) ? 'none' : '';
            row.classList.toggle('is-folded', folded.has(row.dataset.id));
        });
    }
    document.querySelectorAll('.tb-table [data-toggle-row]').forEach(function (row) {
        row.addEventListener('click', function (e) {
            if (e.target.closest('a, button')) return;
            folded.has(row.dataset.id) ? folded.delete(row.dataset.id) : folded.add(row.dataset.id);
            apply();
        });
    });
    var expand = document.getElementById('tbExpand');
    var collapse = document.getElementById('tbCollapse');
    if (expand) expand.addEventListener('click', function () {
        folded.clear(); apply();
        expand.classList.add('active'); collapse.classList.remove('active');
    });
    if (collapse) collapse.addEventListener('click', function () {
        folded.clear();
        rows.forEach(function (row) { if (row.hasAttribute('data-toggle-row') && row.dataset.depth === '0') folded.add(row.dataset.id); });
        apply();
        collapse.classList.add('active'); expand.classList.remove('active');
    });
})();
</script>
@endpush
