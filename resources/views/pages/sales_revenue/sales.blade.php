@extends('main')

@section('title', 'Sales')

@section('content')
<div class="container-fluid py-4">
    @if($reportTitle)
        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-3">
            <div>
                <h4 class="mb-1">{{ $reportTitle }}</h4>
                <div class="text-muted small">{{ $from->format('d M Y') }} – {{ $to->format('d M Y') }}</div>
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

    <div class="card shadow-sm">
        <div class="card-header bg-white d-flex justify-content-between align-items-center flex-wrap gap-2">
            <h5 class="mb-0"><i class="bi bi-receipt me-2"></i>{{ $reportTitle ?: 'Sales' }}</h5>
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
            @include('pages.sales_revenue._filters')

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
</div>
@endsection

@push('styles')
<style>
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
