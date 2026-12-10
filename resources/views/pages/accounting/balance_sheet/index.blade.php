@extends('main')

@section('title', 'Balance Sheet')

@section('content')
@include('pages.accounting.chart_of_accounts._styles')
@include('pages.accounting.journal._styles')
@php
    $s = $report['sections'];
    $cmp = (bool) $previous;
    $cols = $cmp ? 4 : 2;
    $asOfLabel = date('d M Y', strtotime($asOf));
    $cmpLabel = $cmp ? date('d M Y', strtotime($compareTo)) : null;
    $balanced = abs($report['difference']) < 0.005;

    $prev = [];
    if ($cmp) {
        foreach ($previous['sections'] as $section) {
            foreach ($section->rows as $row) $prev[$row->account->id] = $row->amount;
        }
    }
    $money = fn ($v) => $v < 0 ? '(' . number_format(abs($v), 2) . ')' : number_format($v, 2);
    $change = function ($now, $before) {
        $diff = round($now - $before, 2);
        if (abs($diff) < 0.005) return '<span class="pl-chg flat">–</span>';
        return '<span class="pl-chg neutral"><i class="bi bi-arrow-' . ($diff > 0 ? 'up' : 'down') . '-short"></i>' . number_format(abs($diff), 0) . '</span>';
    };
    $ledgerLink = fn ($id) => route('accounting.ledger.index', ['account' => $id, 'date_from' => '2000-01-01', 'date_to' => $asOf]);

    // Current ratio: the top-level "current" parents, when the chart has them.
    $currentOf = fn ($section) => collect($section->rows)->first(fn ($r) => $r->is_parent && $r->depth === 0 && str_contains(mb_strtolower($r->account->name), 'current'))?->amount;
    $currentAssets = $currentOf($s['asset']);
    $currentLiabilities = $currentOf($s['liability']);
    $ratio = $currentAssets !== null && $currentLiabilities ? round($currentAssets / $currentLiabilities, 2) : null;
    $themes = \App\Models\AccountCategory::THEMES;
    $themeFor = ['asset' => $themes['Assets'], 'liability' => $themes['Liabilities'], 'equity' => $themes['Equity']];
@endphp
<div class="coa je pl bs">

    {{-- ================= Header ================= --}}
    <div class="coa-hero">
        <div class="d-flex flex-wrap align-items-center gap-3">
            <div class="flex-grow-1">
                <div class="eyebrow"><i class="bi bi-bank me-1"></i> Accounting</div>
                <h2>Balance Sheet</h2>
                <p>What the business owns and owes as at {{ $asOfLabel }}. Assets must equal liabilities plus equity; equity includes the profit made so far.</p>
            </div>
            <div class="d-flex flex-wrap gap-2 d-print-none">
                <a href="{{ route('accounting.ledger.profit-loss', ['date_from' => $report['year_start'], 'date_to' => $asOf]) }}" class="btn btn-hero-ghost"><i class="bi bi-graph-up-arrow me-1"></i> Profit &amp; Loss</a>
                <button type="button" class="btn btn-hero" onclick="window.print()"><i class="bi bi-printer me-1"></i> Print</button>
            </div>
        </div>
    </div>

    {{-- ================= Filters ================= --}}
    <form method="GET" action="{{ route('accounting.ledger.balance-sheet') }}" class="je-filter mb-3 d-print-none" id="bsForm">
        <div class="row g-2 align-items-end">
            <div class="col-6 col-lg-2">
                <label class="form-label" for="bsAsOf">As at</label>
                <input type="date" name="as_of" id="bsAsOf" class="form-control" value="{{ $asOf }}">
            </div>
            <div class="col-6 col-lg-2">
                <label class="form-label" for="bsCompare">Compare with</label>
                <input type="date" name="compare_to" id="bsCompare" class="form-control" value="{{ $compareTo }}">
            </div>
            <div class="col-12 col-lg-2 d-flex gap-2">
                <button type="submit" class="btn btn-coa flex-grow-1"><i class="bi bi-search me-1"></i> View</button>
                @if($cmp)
                    <a href="{{ route('accounting.ledger.balance-sheet', ['as_of' => $asOf]) }}" class="btn coa-btn-soft" title="Remove comparison" aria-label="Remove comparison"><i class="bi bi-x-lg"></i></a>
                @endif
            </div>
            <div class="col-12 col-lg-6">
                <div class="d-flex flex-wrap align-items-center gap-2">
                    <span class="je-sub">As at:</span>
                    @foreach($quick as $label => $date)
                        <button type="button" class="coa-pill border-0 js-asof {{ $asOf === $date ? 'active' : '' }}" data-date="{{ $date }}">{{ $label }}</button>
                    @endforeach
                </div>
                <div class="d-flex flex-wrap align-items-center gap-2 mt-2">
                    <span class="je-sub">Compare:</span>
                    @foreach($compareOptions as $label => $date)
                        <button type="button" class="coa-pill border-0 js-compare {{ $compareTo === $date ? 'active' : '' }}" data-date="{{ $date }}">{{ $label }}</button>
                    @endforeach
                </div>
            </div>
        </div>
    </form>

    {{-- ================= KPIs ================= --}}
    <div class="row g-3 mb-4">
        @foreach([
            ['Total assets', $s['asset']->total, $cmp ? $previous['sections']['asset']->total : null, $themes['Assets']],
            ['Total liabilities', $s['liability']->total, $cmp ? $previous['sections']['liability']->total : null, $themes['Liabilities']],
            ['Total equity', $report['total_equity'], $cmp ? $previous['total_equity'] : null, $themes['Equity']],
        ] as [$label, $value, $before, $theme])
            <div class="col-6 col-xl-3">
                <div class="coa-stat align-items-start">
                    <div class="icon" style="background:{{ $theme['soft'] }};color:{{ $theme['color'] }}"><i class="bi {{ $theme['icon'] }}"></i></div>
                    <div class="min-w-0">
                        <div class="label">{{ $label }}</div>
                        <div class="value" style="font-size:20px">{{ $money($value) }}</div>
                        @if($cmp)<div class="mt-1">{!! $change($value, $before) !!} <span class="je-sub">since {{ $cmpLabel }}</span></div>@endif
                    </div>
                </div>
            </div>
        @endforeach
        <div class="col-6 col-xl-3">
            <div class="coa-stat tb-status align-items-start {{ $report['has_activity'] ? ($balanced ? 'ok' : 'bad') : '' }}">
                <div class="icon"><i class="bi {{ !$report['has_activity'] ? 'bi-dash-circle' : ($balanced ? 'bi-check2-circle' : 'bi-exclamation-triangle') }}"></i></div>
                <div class="min-w-0">
                    <div class="label">Check</div>
                    <div class="value" style="font-size:18px">
                        @if(!$report['has_activity']) Nothing posted
                        @elseif($balanced) Balanced
                        @else Out by {{ number_format(abs($report['difference']), 2) }}
                        @endif
                    </div>
                    @if($ratio !== null)<div class="je-sub mt-1">Current ratio {{ number_format($ratio, 2) }} : 1</div>@endif
                </div>
            </div>
        </div>
    </div>

    {{-- ================= Statement ================= --}}
    <div class="coa-section">
        <div class="coa-section-head">
            <div class="icon" style="background:rgba(131,22,25,.09);color:#831619"><i class="bi bi-file-earmark-text"></i></div>
            <div class="flex-grow-1">
                <h6>{{ \App\Models\Setting::businessName() }} · Balance Sheet</h6>
                <p>As at {{ $asOfLabel }}@if($cmp) · compared with {{ $cmpLabel }}@endif</p>
            </div>
            @if($report['has_activity'])
                <div class="coa-seg d-print-none">
                    <button type="button" id="bsExpand" class="active">Detailed</button>
                    <button type="button" id="bsCollapse">Summary</button>
                </div>
            @endif
        </div>

        @if(!$report['has_activity'] && !($previous['has_activity'] ?? false))
            <div class="coa-empty py-5">
                <i class="bi bi-bank"></i>
                <div class="fw-semibold">Nothing posted up to {{ $asOfLabel }}</div>
                <small>Enter opening balances with a <a href="{{ route('accounting.journal.create') }}">journal entry</a> (against Opening Balance Equity), and switch on <a href="{{ route('accounting.posting.index') }}">automatic posting</a>.</small>
            </div>
        @else
            <div class="table-responsive">
                <table class="table coa-table pl-table bs-table align-middle mb-0">
                    <thead>
                        <tr>
                            <th>Account</th>
                            <th class="text-end" style="width:180px">{{ $asOfLabel }}</th>
                            @if($cmp)
                                <th class="text-end" style="width:180px">{{ $cmpLabel }}</th>
                                <th class="text-end" style="width:150px">Change</th>
                            @endif
                        </tr>
                    </thead>
                    @foreach(['asset', 'liability', 'equity'] as $key)
                        @php $section = $s[$key]; $theme = $themeFor[$key]; @endphp
                        <tbody style="--cat-color: {{ $theme['color'] }}; --cat-soft: {{ $theme['soft'] }}">
                            <tr class="bs-section"><td colspan="{{ $cols }}"><i class="bi {{ $theme['icon'] }} me-2"></i>{{ $section->title }}</td></tr>
                            @forelse($section->rows as $row)
                                @php $a = $row->account; @endphp
                                <tr class="{{ $row->is_parent ? 'bs-parent' : 'bs-line' }}" data-id="{{ $a->id }}" data-depth="{{ $row->depth }}"
                                    data-ancestors="{{ implode(' ', $row->ancestors) }}" @if($row->is_parent) data-toggle-row @endif>
                                    <td>
                                        <span class="coa-indent" style="--depth:{{ $row->depth }}"></span>
                                        @if($row->is_parent)<i class="bi bi-chevron-down coa-chevron me-1"></i>@endif
                                        <a href="{{ $ledgerLink($a->id) }}" class="{{ $row->is_parent ? 'text-reset fw-bold' : 'tb-link' }}"><span class="pl-code">{{ $a->code }}</span>{{ $a->name }}</a>
                                    </td>
                                    <td class="text-end je-amount {{ $row->is_parent ? '' : 'fw-normal' }} {{ $row->amount < 0 ? 'text-danger' : '' }}">{{ $money($row->amount) }}</td>
                                    @if($cmp)
                                        <td class="text-end je-amount fw-normal text-muted">{{ $money($prev[$a->id] ?? 0) }}</td>
                                        <td class="text-end">{!! $change($row->amount, $prev[$a->id] ?? 0) !!}</td>
                                    @endif
                                </tr>
                            @empty
                                @if($key !== 'equity')
                                    <tr class="bs-line"><td colspan="{{ $cols }}" class="je-sub fst-italic">Nothing posted</td></tr>
                                @endif
                            @endforelse

                            @if($key === 'equity')
                                @foreach([
                                    ['Profit for this financial year', 'since ' . ($report['year_start'] ? date('d M Y', strtotime($report['year_start'])) : 'the start'), $report['current_profit'], $cmp ? $previous['current_profit'] : 0],
                                    ['Retained earnings', 'profit from earlier years, not yet closed', $report['prior_profit'], $cmp ? $previous['prior_profit'] : 0],
                                ] as [$label, $note, $value, $before])
                                    @continue(abs($value) < 0.005 && abs($before) < 0.005)
                                    <tr class="bs-line bs-profit">
                                        <td><span class="pl-code"><i class="bi bi-graph-up-arrow"></i></span>{{ $label }} <span class="je-sub ms-1">· {{ $note }}</span></td>
                                        <td class="text-end je-amount fw-normal {{ $value < 0 ? 'text-danger' : '' }}">{{ $money($value) }}</td>
                                        @if($cmp)
                                            <td class="text-end je-amount fw-normal text-muted">{{ $money($before) }}</td>
                                            <td class="text-end">{!! $change($value, $before) !!}</td>
                                        @endif
                                    </tr>
                                @endforeach
                            @endif

                            @php
                                $total = $key === 'equity' ? $report['total_equity'] : $section->total;
                                $before = $cmp ? ($key === 'equity' ? $previous['total_equity'] : $previous['sections'][$key]->total) : 0;
                            @endphp
                            <tr class="pl-subtotal">
                                <td>Total {{ strtolower($section->title) }}</td>
                                <td class="text-end je-amount">{{ $money($total) }}</td>
                                @if($cmp)
                                    <td class="text-end je-amount">{{ $money($before) }}</td>
                                    <td class="text-end">{!! $change($total, $before) !!}</td>
                                @endif
                            </tr>
                        </tbody>
                        @if($key === 'asset')
                            <tbody>
                                <tr class="pl-result bs-assets">
                                    <td>Total assets</td>
                                    <td class="text-end je-amount">{{ $money($s['asset']->total) }}</td>
                                    @if($cmp)
                                        <td class="text-end je-amount">{{ $money($previous['sections']['asset']->total) }}</td>
                                        <td class="text-end">{!! $change($s['asset']->total, $previous['sections']['asset']->total) !!}</td>
                                    @endif
                                </tr>
                            </tbody>
                        @endif
                    @endforeach
                    <tfoot>
                        <tr class="pl-net {{ $balanced ? '' : 'loss' }}">
                            <td>
                                Total liabilities &amp; equity
                                <span class="pl-margin ms-2">
                                    @if($balanced)<i class="bi bi-check-circle me-1"></i>Equals total assets
                                    @else<i class="bi bi-exclamation-triangle me-1"></i>Out by {{ number_format(abs($report['difference']), 2) }}
                                    @endif
                                </span>
                            </td>
                            <td class="text-end je-amount">{{ $money($report['liabilities_and_equity']) }}</td>
                            @if($cmp)
                                <td class="text-end je-amount">{{ $money($previous['liabilities_and_equity']) }}</td>
                                <td class="text-end">{!! $change($report['liabilities_and_equity'], $previous['liabilities_and_equity']) !!}</td>
                            @endif
                        </tr>
                    </tfoot>
                </table>
            </div>
            <div class="px-3 py-3 border-top je-sub d-print-none">
                <i class="bi bi-info-circle me-1"></i>
                Click an account to see its ledger up to this date. Amounts in brackets run the other way (for example accumulated depreciation or drawings).
                Profit stays in equity until a year-end close moves it to retained earnings.
            </div>
        @endif
    </div>
</div>
@endsection

@push('styles')
<style>
.bs .js-asof, .bs .js-compare { cursor: pointer; }
.bs .js-asof.active, .bs .js-asof:hover, .bs .js-compare.active, .bs .js-compare:hover { background: rgba(131, 22, 25, .1); color: var(--coa-brand); }
.bs .tb-status .icon { background: var(--bs-secondary-bg); color: var(--coa-muted); }
.bs .tb-status.ok .icon { background: rgba(22, 163, 74, .12); color: #15803d; }
.bs .tb-status.ok .value { color: #15803d; }
.bs .tb-status.bad .icon { background: rgba(220, 38, 38, .1); color: #b91c1c; }
.bs .tb-status.bad .value { color: #b91c1c; }
.bs-table .bs-section td { padding-top: 14px; padding-bottom: 10px; font-size: 13px; font-weight: 800; letter-spacing: .06em; text-transform: uppercase; color: var(--cat-color); background: var(--cat-soft); }
.bs-table .bs-parent { cursor: pointer; }
.bs-table .bs-parent td { background: color-mix(in srgb, var(--cat-soft) 35%, transparent); }
.bs-table .bs-parent:hover td { background: var(--cat-soft); }
.bs-table .bs-parent .pl-code { color: var(--cat-color); }
.bs-table .bs-line td:first-child { padding-left: 20px; }
.bs-table .bs-profit td { background: rgba(124, 58, 237, .04); }
.bs-table tr.is-folded .coa-chevron { transform: rotate(-90deg); }
.bs-table .bs-assets td { background: rgba(37, 99, 235, .07); color: #1d4ed8; border-color: rgba(37, 99, 235, .3); }
.pl-chg { display: inline-flex; align-items: center; gap: 2px; font-size: 12px; font-weight: 700; padding: 2px 8px; border-radius: 999px; white-space: nowrap; }
.pl-chg.neutral { background: var(--bs-secondary-bg); color: var(--bs-body-color); }
.pl-chg.flat { color: var(--coa-muted); }
.pl-table .pl-code { display: inline-block; min-width: 64px; font-size: 12.5px; font-weight: 600; color: var(--coa-muted); }
.pl-table .tb-link { color: var(--bs-body-color); text-decoration: none; }
.pl-table .tb-link:hover { color: var(--coa-brand); }
.pl-table .pl-subtotal td { font-weight: 800; border-top: 1px solid var(--bs-body-color); border-bottom: 0; }
.pl-table .pl-result td { font-weight: 800; font-size: 15px; border-top: 2px solid; border-bottom: 2px solid; }
.pl-table .pl-net td { background: var(--coa-brand); color: #fff; font-weight: 800; font-size: 16px; padding-top: 16px; padding-bottom: 16px; border: 0; }
.pl-table .pl-net.loss td { background: #b91c1c; }
.pl-table .pl-net .pl-chg { background: rgba(255, 255, 255, .18); color: #fff; }
.pl-margin { font-size: 12px; font-weight: 700; padding: 3px 10px; border-radius: 999px; background: rgba(255, 255, 255, .18); }
@media print {
    .bs .coa-hero, .bs .row.g-3 { display: none !important; }
    .bs-table tr { display: table-row !important; }
    .pl-table .pl-net td, .bs-table .bs-section td { -webkit-print-color-adjust: exact; print-color-adjust: exact; }
}
</style>
@endpush

@push('scripts')
<script>
(function () {
    var form = document.getElementById('bsForm');
    form.querySelectorAll('.js-asof').forEach(function (b) {
        b.addEventListener('click', function () { document.getElementById('bsAsOf').value = b.dataset.date; form.submit(); });
    });
    form.querySelectorAll('.js-compare').forEach(function (b) {
        b.addEventListener('click', function () { document.getElementById('bsCompare').value = b.dataset.date; form.submit(); });
    });

    // Fold parents; "Summary" shows the top level only.
    var folded = new Set();
    var rows = Array.prototype.slice.call(document.querySelectorAll('.bs-table tr[data-id]'));
    function apply() {
        rows.forEach(function (row) {
            var ancestors = row.dataset.ancestors ? row.dataset.ancestors.split(' ') : [];
            row.style.display = ancestors.some(function (id) { return folded.has(id); }) ? 'none' : '';
            row.classList.toggle('is-folded', folded.has(row.dataset.id));
        });
    }
    document.querySelectorAll('.bs-table [data-toggle-row]').forEach(function (row) {
        row.addEventListener('click', function (e) {
            if (e.target.closest('a, button')) return;
            folded.has(row.dataset.id) ? folded.delete(row.dataset.id) : folded.add(row.dataset.id);
            apply();
        });
    });
    var expand = document.getElementById('bsExpand'), collapse = document.getElementById('bsCollapse');
    if (expand) expand.addEventListener('click', function () {
        folded.clear(); apply(); expand.classList.add('active'); collapse.classList.remove('active');
    });
    if (collapse) collapse.addEventListener('click', function () {
        folded.clear();
        rows.forEach(function (row) { if (row.hasAttribute('data-toggle-row') && row.dataset.depth === '0') folded.add(row.dataset.id); });
        apply(); collapse.classList.add('active'); expand.classList.remove('active');
    });
})();
</script>
@endpush
