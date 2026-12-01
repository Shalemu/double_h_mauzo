@extends('main')

@section('title', 'Sales')

@section('content')
<div class="container-fluid py-4">
    @if($reportTitle)
        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-3">
            <div>
                <h4 class="mb-1">{{ $reportTitle }}</h4>
                <div class="text-muted small">{{ $singleDayReport ? $from->format('d M Y') : $from->format('d M Y') . ' to ' . $to->format('d M Y') }}</div>
            </div>
            <a href="{{ route('admin.sales.index', array_filter(['shop' => $shopId], fn ($value) => $value !== null && $value !== '')) }}" class="btn btn-outline-secondary btn-sm">
                <i class="bi bi-arrow-left me-1"></i> All sales
            </a>
        </div>
    @endif

    <div class="row g-3 mb-3">
        <div class="col-md-4"><div class="card border rounded-3 shadow-sm h-100"><div class="card-body">
            <div class="text-muted small">Sales</div><div class="fs-4 fw-bold">{{ number_format($totals->count) }}</div>
        </div></div></div>
        <div class="col-md-4"><div class="card border rounded-3 shadow-sm h-100"><div class="card-body">
            <div class="text-muted small">Total sold (Tsh)</div><div class="fs-4 fw-bold">{{ number_format($totals->total, 2) }}</div>
        </div></div></div>
        <div class="col-md-4"><div class="card border rounded-3 shadow-sm h-100"><div class="card-body">
            <div class="text-muted small">Unpaid / credit (Tsh)</div><div class="fs-4 fw-bold text-danger">{{ number_format($totals->credit, 2) }}</div>
        </div></div></div>
    </div>

    @if(!$reportTitle)
    <div class="card border rounded-3 shadow-sm mb-3">
        <div class="card-body p-3 p-lg-4">
            <div class="row g-3">
                @foreach($salesPeriods as $period => $summary)
                    <div class="col-6 col-lg-3">
                        @php
                            [$periodStart, $periodEnd] = $summary['range'];
                            $periodSlug = match ($period) {
                                'Today' => 'today',
                                'Last month' => 'last-month',
                                'This month' => 'this-month',
                                default => 'this-year',
                            };
                            $periodUrl = route('admin.sales.period-report', array_filter([
                                'period' => $periodSlug,
                                'shop' => $shopId,
                            ], fn ($value) => $value !== null && $value !== ''));
                        @endphp
                        @php
                            $periodTone = match ($period) {
                                'Today' => 'today',
                                'Last month' => 'last-month',
                                'This month' => 'this-month',
                                default => 'this-year',
                            };
                        @endphp
                        <a href="{{ $periodUrl }}" class="card border-0 rounded-3 h-100 text-decoration-none sales-period-card sales-period-card--{{ $periodTone }}" aria-label="View {{ strtolower($period) }} sales report">
                            <div class="card-body">
                                <div class="d-flex align-items-start justify-content-between gap-2">
                                    <div>
                                        <div class="sales-period-label">{{ $period }} sales</div>
                                        <div class="sales-period-total">{{ number_format($summary['total'], 2) }} <span>Tsh</span></div>
                                    </div>
                                    <span class="sales-period-icon"><i class="bi bi-receipt" aria-hidden="true"></i></span>
                                </div>
                                <div class="sales-period-action">View report <i class="bi bi-arrow-right" aria-hidden="true"></i></div>
                            </div>
                        </a>
                    </div>
                @endforeach
            </div>
        </div>
    </div>
    @endif

    @if(!$reportTitle && $dailySales)
        <div class="card border rounded-3 shadow-sm mb-3">
            <div class="card-header sales-dates-header d-flex justify-content-between align-items-center flex-wrap gap-3">
                <div class="d-flex align-items-center gap-3">
                    <span class="sales-dates-title-icon"><i class="bi bi-calendar2-week" aria-hidden="true"></i></span>
                    <div>
                        <h5 class="mb-1 fw-bold">Sales by date</h5>
                        <div class="small text-muted">Browse daily totals and open a date to view its report</div>
                    </div>
                </div>
                <form method="GET" action="{{ route('admin.sales.index') }}" class="sales-date-search-panel d-flex align-items-end gap-2" data-auto-submit-date-search>
                    @if($shopId)<input type="hidden" name="shop" value="{{ $shopId }}">@endif
                    <div class="d-flex align-items-center gap-2">
                        <label for="sales-date-search" class="form-label small fw-semibold mb-0 text-nowrap">Find a date</label>
                        <input id="sales-date-search" type="date" name="date_search" value="{{ $dateSearch }}" class="form-control form-control-sm">
                    </div>
                    @if($dateSearch)
                        <a class="btn btn-sm btn-outline-secondary" href="{{ route('admin.sales.index', array_filter(['shop' => $shopId], fn ($value) => $value !== null && $value !== '')) }}">Clear</a>
                    @endif
                </form>
            </div>
            <div class="table-responsive">
                <table class="table table-hover align-middle text-center mb-0">
                    <thead class="table-light">
                        <tr><th>Date</th><th>Sales</th><th>Total sold (Tsh)</th><th>Unpaid / credit (Tsh)</th><th></th></tr>
                    </thead>
                    <tbody>
                        @forelse($dailySales as $day)
                            <tr>
                                <td class="fw-semibold">
                                    <a class="text-decoration-none" href="{{ route('admin.sales.date-report', array_filter(['date' => $day->sale_date, 'shop' => $shopId], fn ($value) => $value !== null && $value !== '')) }}">
                                        {{ \Carbon\Carbon::parse($day->sale_date)->format('d M Y') }}
                                    </a>
                                </td>
                                <td>{{ number_format($day->count) }}</td>
                                <td>{{ number_format($day->total, 2) }}</td>
                                <td class="{{ $day->credit > 0 ? 'text-danger' : '' }}">{{ number_format($day->credit, 2) }}</td>
                                <td>
                                    <a class="btn btn-sm btn-outline-primary" href="{{ route('admin.sales.date-report', array_filter(['date' => $day->sale_date, 'shop' => $shopId], fn ($value) => $value !== null && $value !== '')) }}" aria-label="View sales report for {{ $day->sale_date }}" title="View sales for this date">
                                        <i class="bi bi-box-arrow-up-right" aria-hidden="true"></i>
                                    </a>
                                </td>
                            </tr>
                        @empty
                            <tr><td colspan="5" class="text-muted py-4">No sales found for that date.</td></tr>
                        @endforelse
                    </tbody>
                </table>
            </div>
            <div class="card-body py-2">{{ $dailySales->links('pagination::bootstrap-4') }}</div>
        </div>
    @endif
    @if(!$reportTitle)
        <script>
            document.addEventListener('change', function (event) {
                const field = event.target;
                const form = field.closest('form[data-auto-submit-date-search]');
                if (form && field.name === 'date_search') form.requestSubmit ? form.requestSubmit() : form.submit();
            });
        </script>
    @endif

    @if($reportTitle)
    <div class="card shadow-sm">
        <div class="card-header bg-white d-flex justify-content-between align-items-center flex-wrap gap-2">
            <h5 class="mb-0"><i class="bi bi-receipt me-2"></i>{{ $reportTitle ? 'Sales details' : 'Sales' }}</h5>
            @php $exportParams = ['shop' => $shopId ?? '', 'from' => $from->toDateString(), 'to' => $to->toDateString()]; @endphp
            <div class="d-flex gap-2">
                <a href="{{ route('admin.sales.export.excel', $exportParams) }}" class="btn btn-sm btn-success">
                    <i class="bi bi-file-earmark-excel"></i> Export Excel
                </a>
                <a href="{{ route('admin.sales.export.pdf', $exportParams) }}" class="btn btn-sm btn-danger">
                    <i class="bi bi-file-earmark-pdf"></i> Export PDF
                </a>
            </div>
        </div>
        <div class="card-body">
            @include('pages.sales_revenue._filters', ['autoApply' => true, 'singleDayReport' => $singleDayReport])

            <div class="table-responsive">
                <table class="table table-bordered align-middle text-center mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>#</th>
                            <th>Date</th>
                            <th>Shop</th>
                            <th>Sold by</th>
                            <th>Customer</th>
                            <th>Items</th>
                            <th>Payment</th>
                            <th>Total (Tsh)</th>
                            <th>Balance (Tsh)</th>
                            <th></th>
                        </tr>
                    </thead>
                    <tbody>
                        @forelse($sales as $sale)
                            <tr>
                                <td>{{ $sale->id }}</td>
                                <td class="text-nowrap">{{ $sale->created_at->format('d M Y H:i') }}</td>
                                <td>{{ $sale->shop->name ?? 'N/A' }}</td>
                                <td>{{ $sale->staff->full_name ?? ($sale->admin->name ?? 'N/A') }}</td>
                                <td>{{ $sale->customer->name ?? 'Walk-in' }}</td>
                                <td>{{ $sale->items_count }}</td>
                                <td>{{ ucfirst($sale->payment_type ?? $sale->payment_method ?? '—') }}</td>
                                <td>{{ number_format($sale->total, 2) }}</td>
                                <td class="{{ $sale->remaining_amount > 0 ? 'text-danger' : '' }}">{{ number_format($sale->remaining_amount ?? 0, 2) }}</td>
                                <td>
                                    <a class="btn btn-sm btn-outline-primary text-nowrap" href="{{ route('admin.sales.show', $sale->id) }}"
                                       aria-label="View sale #{{ $sale->id }}">
                                        <i class="bi bi-eye"></i> View
                                    </a>
                                </td>
                            </tr>
                        @empty
                            <tr><td colspan="10" class="text-muted py-4">No sales in this period.</td></tr>
                        @endforelse
                    </tbody>
                </table>
            </div>
            <div class="mt-3">{{ $sales->links('pagination::bootstrap-4') }}</div>
        </div>
    </div>
    @endif
</div>
@endsection

@push('styles')
<style>
    .sales-report-filter--single-day {
        margin-bottom: 1rem !important;
        padding: .9rem 1rem;
        border: 1px solid #e3e9f0;
        border-radius: .85rem;
        background: linear-gradient(115deg, #f8fbff, #fff 72%);
    }
    .sales-report-filter--single-day .form-label {
        color: #586779;
        font-size: .72rem;
        font-weight: 700;
        letter-spacing: .035em;
        text-transform: uppercase;
    }
    .sales-report-filter--single-day .form-select {
        min-height: 38px;
        border-color: #dce4ed;
        border-radius: .6rem;
        background-color: #fff;
    }
    .sales-report-date-value {
        display: flex;
        min-height: 38px;
        align-items: center;
        padding: .375rem .75rem;
        border: 1px solid #dce4ed;
        border-radius: .6rem;
        background: #fff;
        color: #243447;
        font-size: .875rem;
        font-weight: 600;
    }
    .sales-report-date-value i {
        color: #2766b1;
    }
    .sales-dates-header {
        padding: 1rem 1.25rem;
        border-bottom: 1px solid #e9edf2;
        background: linear-gradient(115deg, #f8fbff, #fff 70%);
    }
    .sales-dates-title-icon {
        display: grid;
        width: 44px;
        height: 44px;
        flex: 0 0 44px;
        place-items: center;
        border: 1px solid #dce8f7;
        border-radius: 13px;
        background: #edf5ff;
        color: #2766b1;
        font-size: 1.15rem;
    }
    .sales-date-search-panel {
        padding: .65rem .75rem;
        border: 1px solid #e3e9f0;
        border-radius: .75rem;
        background: #fff;
        box-shadow: 0 2px 8px rgba(33, 37, 41, .04);
    }
    .sales-date-search-panel .form-label {
        color: #495057;
    }
    .sales-period-card {
        transition: box-shadow .15s ease, transform .15s ease;
        min-height: 108px;
    }
    .sales-period-card:hover,
    .sales-period-card:focus-visible {
        box-shadow: 0 .4rem 1rem rgba(33, 37, 41, .12) !important;
        transform: translateY(-3px);
    }
    .sales-period-card:focus-visible {
        outline: 3px solid rgba(13, 110, 253, .25);
        outline-offset: 2px;
    }
    .sales-period-label {
        color: #495057;
        font-size: .8rem;
        font-weight: 600;
    }
    .sales-period-total {
        margin-top: .2rem;
        color: #212529;
        font-size: 1.2rem;
        font-weight: 700;
        line-height: 1.25;
    }
    .sales-period-total span {
        color: #6c757d;
        font-size: .72rem;
        font-weight: 500;
    }
    .sales-period-icon {
        display: grid;
        width: 34px;
        height: 34px;
        flex: 0 0 34px;
        place-items: center;
        border-radius: 10px;
        background: rgba(255, 255, 255, .72);
        color: var(--period-accent);
    }
    .sales-period-action {
        display: flex;
        align-items: center;
        justify-content: space-between;
        margin-top: .6rem;
        padding-top: .4rem;
        border-top: 1px solid rgba(33, 37, 41, .09);
        color: #343a40;
        font-size: .78rem;
        font-weight: 600;
    }
    .sales-period-action i {
        color: var(--period-accent);
        transition: transform .15s ease;
    }
    .sales-period-card:hover .sales-period-action i,
    .sales-period-card:focus-visible .sales-period-action i {
        transform: translateX(3px);
    }
    .sales-period-card--today {
        --period-accent: #0d6efd;
        background: #eef5ff;
    }
    .sales-period-card--last-month {
        --period-accent: #6f42c1;
        background: #f5f0ff;
    }
    .sales-period-card--this-month {
        --period-accent: #198754;
        background: #edf8f1;
    }
    .sales-period-card--this-year {
        --period-accent: #d97706;
        background: #fff6e8;
    }
</style>
@endpush
