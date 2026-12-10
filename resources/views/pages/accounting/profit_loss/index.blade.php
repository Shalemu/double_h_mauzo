@extends('main')

@section('title', 'Profit & Loss')

@section('content')
@include('pages.accounting.chart_of_accounts._styles')
@include('pages.accounting.journal._styles')
@php
    $s = $report['sections'];
    $cmp = (bool) $previous;
    $fromLabel = date('d M Y', strtotime($filters['date_from']));
    $toLabel = date('d M Y', strtotime($filters['date_to']));
    $cols = $cmp ? 4 : 2;

    // Previous-period amounts: per account, per group, per section.
    $prevAccount = [];
    $prevGroup = [];
    if ($cmp) {
        foreach ($previous['sections'] as $key => $section) {
            foreach ($section->groups as $group) {
                $prevGroup[$key . ':' . ($group->parent?->id ?? 0)] = $group->total;
                foreach ($group->rows as $row) $prevAccount[$row->account->id] = $row->amount;
            }
        }
    }

    // A negative amount (a return, a loss) is shown in brackets.
    $money = fn ($v) => $v < 0 ? '(' . number_format(abs($v), 2) . ')' : number_format($v, 2);
    // Change against the previous period; for costs a rise is bad.
    $change = function ($now, $before, bool $cost = false) {
        $diff = round($now - $before, 2);
        if (abs($diff) < 0.005) return '<span class="pl-chg flat">–</span>';
        $good = $cost ? $diff < 0 : $diff > 0;
        $pct = abs($before) >= 0.005 ? ' · ' . number_format(abs($diff) / abs($before) * 100, 1) . '%' : '';
        return '<span class="pl-chg ' . ($good ? 'up' : 'down') . '"><i class="bi bi-arrow-' . ($diff > 0 ? 'up' : 'down') . '-short"></i>'
            . number_format(abs($diff), 0) . $pct . '</span>';
    };
    $ledgerLink = fn ($id) => route('accounting.ledger.index', ['account' => $id, 'date_from' => $filters['date_from'], 'date_to' => $filters['date_to']]);
    $net = $report['net_profit'];
    $compareLabel = $cmp ? date('d M Y', strtotime($compareRange[0])) . ' – ' . date('d M Y', strtotime($compareRange[1])) : null;
@endphp
<div class="coa je pl">

    {{-- ================= Header ================= --}}
    <div class="coa-hero">
        <div class="d-flex flex-wrap align-items-center gap-3">
            <div class="flex-grow-1">
                <div class="eyebrow"><i class="bi bi-graph-up-arrow me-1"></i> Accounting</div>
                <h2>Profit &amp; Loss</h2>
                <p>What the business earned and spent from {{ $fromLabel }} to {{ $toLabel }}: revenue less cost of sales gives gross profit; add other income and take off operating expenses for the net profit.</p>
            </div>
            <div class="d-flex flex-wrap gap-2 d-print-none">
                <a href="{{ route('accounting.ledger.trial-balance', ['as_of' => $filters['date_to']]) }}" class="btn btn-hero-ghost"><i class="bi bi-clipboard-data me-1"></i> Trial Balance</a>
                <button type="button" class="btn btn-hero" onclick="window.print()"><i class="bi bi-printer me-1"></i> Print</button>
            </div>
        </div>
    </div>

    {{-- ================= Filters ================= --}}
    <form method="GET" action="{{ route('accounting.ledger.profit-loss') }}" class="je-filter mb-3 d-print-none" id="plForm">
        <div class="row g-2 align-items-end">
            <div class="col-6 col-lg-2">
                <label class="form-label" for="plFrom">From</label>
                <input type="date" name="date_from" id="plFrom" class="form-control" value="{{ $filters['date_from'] }}">
            </div>
            <div class="col-6 col-lg-2">
                <label class="form-label" for="plTo">To</label>
                <input type="date" name="date_to" id="plTo" class="form-control" value="{{ $filters['date_to'] }}">
            </div>
            <div class="col-12 col-lg-3">
                <label class="form-label" for="plCompare">Compare with</label>
                <select name="compare" id="plCompare" class="form-select">
                    <option value="">No comparison</option>
                    <option value="previous" @selected($filters['compare'] === 'previous')>Previous period (same length)</option>
                    <option value="last_year" @selected($filters['compare'] === 'last_year')>Same period last year</option>
                </select>
            </div>
            <div class="col-12 col-lg-2">
                <button type="submit" class="btn btn-coa w-100"><i class="bi bi-search me-1"></i> View</button>
            </div>
        </div>
        <div class="d-flex flex-wrap align-items-center gap-2 mt-3">
            <span class="je-sub me-1">Quick range:</span>
            @foreach($ranges as $label => [$rFrom, $rTo])
                <button type="button" class="coa-pill border-0 js-range {{ $filters['date_from'] === $rFrom && $filters['date_to'] === $rTo ? 'active' : '' }}"
                        data-from="{{ $rFrom }}" data-to="{{ $rTo }}">{{ $label }}</button>
            @endforeach
        </div>
    </form>

    {{-- ================= KPIs ================= --}}
    <div class="row g-3 mb-4">
        @foreach([
            ['Net revenue', $s['revenue']->total, $cmp ? $previous['sections']['revenue']->total : null, false, 'bi-cash-stack', '#2563eb', null],
            ['Gross profit', $report['gross_profit'], $cmp ? $previous['gross_profit'] : null, false, 'bi-bar-chart-line', '#059669', $report['gross_margin']],
            ['Operating expenses', $s['expenses']->total, $cmp ? $previous['sections']['expenses']->total : null, true, 'bi-wallet2', '#dc2626', null],
            [$net < 0 ? 'Net loss' : 'Net profit', $net, $cmp ? $previous['net_profit'] : null, false, $net < 0 ? 'bi-graph-down-arrow' : 'bi-graph-up-arrow', $net < 0 ? '#b91c1c' : '#831619', $report['net_margin']],
        ] as [$label, $value, $before, $cost, $icon, $color, $margin])
            <div class="col-6 col-xl-3">
                <div class="coa-stat align-items-start">
                    <div class="icon" style="background:color-mix(in srgb, {{ $color }} 11%, transparent);color:{{ $color }}"><i class="bi {{ $icon }}"></i></div>
                    <div class="min-w-0">
                        <div class="label">{{ $label }}</div>
                        <div class="value" style="font-size:20px;{{ $value < 0 ? 'color:#b91c1c' : '' }}">{{ $money($value) }}</div>
                        <div class="je-sub mt-1">
                            @if($margin !== null){{ number_format($margin, 1) }}% of revenue @endif
                            @if($cmp) {!! $change($value, $before, $cost) !!} @endif
                        </div>
                    </div>
                </div>
            </div>
        @endforeach
    </div>

    {{-- ================= Statement ================= --}}
    <div class="coa-section">
        <div class="coa-section-head">
            <div class="icon" style="background:rgba(131,22,25,.09);color:#831619"><i class="bi bi-file-earmark-bar-graph"></i></div>
            <div>
                <h6>{{ \App\Models\Setting::businessName() }} · Profit &amp; Loss</h6>
                <p>{{ $fromLabel }} – {{ $toLabel }}@if($cmp) · compared with {{ $compareLabel }}@endif</p>
            </div>
        </div>

        @if(!$report['has_activity'] && !($previous['has_activity'] ?? false))
            <div class="coa-empty py-5">
                <i class="bi bi-graph-up"></i>
                <div class="fw-semibold">No income or expenses posted in this period</div>
                <small>Figures appear once sales, purchases and expenses are posted: see <a href="{{ route('accounting.posting.index') }}">Posting Settings</a>.</small>
            </div>
        @else
            <div class="table-responsive">
                <table class="table coa-table pl-table align-middle mb-0">
                    <thead>
                        <tr>
                            <th>Account</th>
                            <th class="text-end" style="width:180px">{{ $cmp ? 'This period' : 'Amount (TZS)' }}</th>
                            @if($cmp)
                                <th class="text-end" style="width:180px">Compared period</th>
                                <th class="text-end" style="width:170px">Change</th>
                            @endif
                        </tr>
                    </thead>

                    @foreach([['revenue', false], ['cost_of_sales', true], 'gross', ['other_income', false], ['expenses', true], 'net'] as $part)
                        @if($part === 'gross')
                            <tbody>
                                <tr class="pl-result">
                                    <td>Gross profit @if($report['gross_margin'] !== null)<span class="je-sub ms-1">· {{ number_format($report['gross_margin'], 1) }}% margin</span>@endif</td>
                                    <td class="text-end je-amount">{{ $money($report['gross_profit']) }}</td>
                                    @if($cmp)
                                        <td class="text-end je-amount">{{ $money($previous['gross_profit']) }}</td>
                                        <td class="text-end">{!! $change($report['gross_profit'], $previous['gross_profit']) !!}</td>
                                    @endif
                                </tr>
                            </tbody>
                            @continue
                        @endif
                        @if($part === 'net')
                            <tfoot>
                                <tr class="pl-net {{ $net < 0 ? 'loss' : '' }}">
                                    <td>{{ $net < 0 ? 'Net loss' : 'Net profit' }} @if($report['net_margin'] !== null)<span class="pl-margin ms-2">{{ number_format($report['net_margin'], 1) }}% of revenue</span>@endif</td>
                                    <td class="text-end je-amount">{{ $money($net) }}</td>
                                    @if($cmp)
                                        <td class="text-end je-amount">{{ $money($previous['net_profit']) }}</td>
                                        <td class="text-end">{!! $change($net, $previous['net_profit']) !!}</td>
                                    @endif
                                </tr>
                            </tfoot>
                            @continue
                        @endif

                        @php
                            [$key, $cost] = $part;
                            $section = $s[$key];
                            $before = $cmp ? $previous['sections'][$key] : null;
                            // Groups in this period, plus any that only had activity in the compared one.
                            $groups = $section->groups;
                            if ($cmp) {
                                $here = $groups->map(fn ($g) => $g->parent?->id ?? 0)->all();
                                $groups = $groups->concat($before->groups->reject(fn ($g) => in_array($g->parent?->id ?? 0, $here, true))
                                    ->map(fn ($g) => (object) ['parent' => $g->parent, 'rows' => collect(), 'total' => 0, 'only_before' => $g]));
                            }
                        @endphp
                        <tbody>
                            <tr class="pl-section"><td colspan="{{ $cols }}">{{ $section->title }}</td></tr>
                            @forelse($groups as $group)
                                @php
                                    $gk = $key . ':' . ($group->parent?->id ?? 0);
                                    $rows = $group->rows;
                                    if ($cmp) {
                                        $ids = $rows->pluck('account.id')->all();
                                        $extra = ($group->only_before ?? null)?->rows
                                            ?? $before->groups->first(fn ($g) => ($g->parent?->id ?? 0) === ($group->parent?->id ?? 0))?->rows
                                            ?? collect();
                                        $rows = $rows->concat($extra->reject(fn ($r) => in_array($r->account->id, $ids, true))
                                            ->map(fn ($r) => (object) ['account' => $r->account, 'amount' => 0]));
                                    }
                                @endphp
                                @if($group->parent)
                                    <tr class="pl-group">
                                        <td><a href="{{ $ledgerLink($group->parent->id) }}" class="text-reset"><span class="pl-code">{{ $group->parent->code }}</span>{{ $group->parent->name }}</a></td>
                                        <td class="text-end je-amount">{{ $money($group->total) }}</td>
                                        @if($cmp)
                                            <td class="text-end je-amount">{{ $money($prevGroup[$gk] ?? 0) }}</td>
                                            <td class="text-end">{!! $change($group->total, $prevGroup[$gk] ?? 0, $cost) !!}</td>
                                        @endif
                                    </tr>
                                @endif
                                @foreach($rows as $row)
                                    <tr class="pl-line {{ $group->parent ? 'nested' : '' }}">
                                        <td><a href="{{ $ledgerLink($row->account->id) }}" class="tb-link"><span class="pl-code">{{ $row->account->code }}</span>{{ $row->account->name }}</a></td>
                                        <td class="text-end je-amount fw-normal {{ $row->amount < 0 ? 'text-danger' : '' }}">{{ $money($row->amount) }}</td>
                                        @if($cmp)
                                            <td class="text-end je-amount fw-normal text-muted">{{ $money($prevAccount[$row->account->id] ?? 0) }}</td>
                                            <td class="text-end">{!! $change($row->amount, $prevAccount[$row->account->id] ?? 0, $cost) !!}</td>
                                        @endif
                                    </tr>
                                @endforeach
                            @empty
                                <tr class="pl-line"><td colspan="{{ $cols }}" class="je-sub fst-italic">Nothing posted</td></tr>
                            @endforelse
                            <tr class="pl-subtotal">
                                <td>Total {{ strtolower($section->title) }}</td>
                                <td class="text-end je-amount">{{ $money($section->total) }}</td>
                                @if($cmp)
                                    <td class="text-end je-amount">{{ $money($before->total) }}</td>
                                    <td class="text-end">{!! $change($section->total, $before->total, $cost) !!}</td>
                                @endif
                            </tr>
                        </tbody>
                    @endforeach
                </table>
            </div>
            <div class="px-3 py-3 border-top je-sub d-print-none">
                <i class="bi bi-info-circle me-1"></i>
                Click an account to see its ledger for the period. Sales returns and discounts reduce revenue, so they show in brackets.
            </div>
        @endif
    </div>
</div>
@endsection

@push('styles')
<style>
.pl .js-range { cursor: pointer; }
.pl .js-range.active, .pl .js-range:hover { background: rgba(131, 22, 25, .1); color: var(--coa-brand); }
.pl-table td { border-color: var(--coa-border); }
.pl-table .pl-section td { padding-top: 18px; font-size: 12px; font-weight: 800; letter-spacing: .08em; text-transform: uppercase; color: var(--coa-brand); border-bottom: 1px solid var(--coa-border); }
.pl-table .pl-group td { font-weight: 700; background: var(--bs-tertiary-bg); }
.pl-table .pl-line td:first-child { padding-left: 28px; }
.pl-table .pl-line.nested td:first-child { padding-left: 48px; }
.pl-table .pl-code { display: inline-block; min-width: 64px; font-size: 12.5px; font-weight: 600; color: var(--coa-muted); }
.pl-table .tb-link { color: var(--bs-body-color); text-decoration: none; }
.pl-table .tb-link:hover { color: var(--coa-brand); }
.pl-table .pl-subtotal td { font-weight: 800; border-top: 1px solid var(--bs-body-color); border-bottom: 0; }
.pl-table .pl-result td { font-weight: 800; font-size: 15px; background: rgba(5, 150, 105, .08); color: #047857; border-top: 2px solid rgba(5, 150, 105, .35); border-bottom: 2px solid rgba(5, 150, 105, .35); }
.pl-table .pl-net td { background: var(--coa-brand); color: #fff; font-weight: 800; font-size: 16.5px; padding-top: 16px; padding-bottom: 16px; border: 0; }
.pl-table .pl-net.loss td { background: #b91c1c; }
.pl-table .pl-net .pl-chg { background: rgba(255, 255, 255, .18); color: #fff; }
.pl-margin { font-size: 12px; font-weight: 700; padding: 3px 10px; border-radius: 999px; background: rgba(255, 255, 255, .18); }
.pl-chg { display: inline-flex; align-items: center; gap: 2px; font-size: 12px; font-weight: 700; padding: 2px 8px; border-radius: 999px; white-space: nowrap; }
.pl-chg.up { background: rgba(22, 163, 74, .12); color: #15803d; }
.pl-chg.down { background: rgba(220, 38, 38, .1); color: #b91c1c; }
.pl-chg.flat { color: var(--coa-muted); }
@media print {
    .pl .coa-hero, .pl .row.g-3 { display: none !important; }
    .pl-table .pl-net td, .pl-table .pl-result td { -webkit-print-color-adjust: exact; print-color-adjust: exact; }
}
</style>
@endpush

@push('scripts')
<script>
(function () {
    var form = document.getElementById('plForm');
    form.querySelectorAll('.js-range').forEach(function (button) {
        button.addEventListener('click', function () {
            document.getElementById('plFrom').value = button.dataset.from;
            document.getElementById('plTo').value = button.dataset.to;
            form.submit();
        });
    });
    document.getElementById('plCompare').addEventListener('change', function () { form.submit(); });
})();
</script>
@endpush
