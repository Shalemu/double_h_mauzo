@extends('main')

@section('title', 'Sales Returns')

@section('content')
@php $canReturn = auth()->user()->hasPermission('sales-returns.create'); @endphp
<div class="container-fluid py-4">

    <div class="row g-3 mb-3">
        <div class="col-md-4"><div class="card shadow-sm"><div class="card-body">
            <div class="text-muted small">{{ $tab === 'sales' ? 'Sales' : 'Returns' }}</div><div class="fs-4 fw-bold">{{ number_format($totals->count) }}</div>
        </div></div></div>
        <div class="col-md-4"><div class="card shadow-sm"><div class="card-body">
            <div class="text-muted small">{{ $tab === 'sales' ? 'Total sold (Tsh)' : 'Units returned' }}</div><div class="fs-4 fw-bold">{{ $tab === 'sales' ? number_format($totals->amount, 2) : number_format($totals->quantity) }}</div>
        </div></div></div>
        <div class="col-md-4"><div class="card shadow-sm"><div class="card-body">
            <div class="text-muted small">{{ $tab === 'sales' ? 'Unpaid / credit (Tsh)' : 'Refunded (Tsh)' }}</div><div class="fs-4 fw-bold text-danger">{{ number_format($tab === 'sales' ? $totals->credit : $totals->amount, 2) }}</div>
        </div></div></div>
    </div>

    <div class="card shadow-sm">
        <div class="card-header bg-white">
            <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-2">
                <div>
                    <h5 class="mb-0"><i class="bi bi-arrow-return-left me-2"></i>Sales Returns</h5>
                    <small class="text-muted">When a customer brings goods back: find the sale, click <strong>Return</strong>, choose how many and why. Stock goes back automatically.</small>
                </div>
            </div>
            <ul class="nav nav-tabs card-header-tabs">
                <li class="nav-item">
                    <a class="nav-link {{ $tab === 'sales' ? 'active' : '' }}" href="{{ request()->fullUrlWithQuery(['tab' => 'sales', 'history_page' => null]) }}">
                        <i class="bi bi-receipt me-1"></i> Sales
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link {{ $tab === 'history' ? 'active' : '' }}" href="{{ request()->fullUrlWithQuery(['tab' => 'history', 'sales_page' => null]) }}">
                        <i class="bi bi-clock-history me-1"></i> Returns history <span class="badge bg-light text-dark border ms-1">{{ number_format($totals->count) }}</span>
                    </a>
                </li>
            </ul>
        </div>

        <div class="card-body">
            <form method="GET" class="row g-2 align-items-end mb-3 {{ $tab === 'history' || $tab === 'sales' ? 'returns-date-filters' : '' }}" data-history-date-filter="{{ $tab === 'history' ? 'true' : 'false' }}" data-sales-date-filter="{{ $tab === 'sales' ? 'true' : 'false' }}">
                <input type="hidden" name="tab" value="{{ $tab }}">
                <div class="col-sm-6 col-md-3">
                    <label class="form-label small mb-1">Shop</label>
                    <select name="shop" class="form-select form-select-sm">
                        <option value="">All shops</option>
                        @foreach($shops as $shop)
                            <option value="{{ $shop->id }}" {{ (string) $shopId === (string) $shop->id ? 'selected' : '' }}>{{ $shop->name }}</option>
                        @endforeach
                    </select>
                </div>
                @if($tab === 'sales')
                    @if($singleDateSales)
                        <div class="col-sm-6 col-md-3">
                            <label class="form-label small mb-1">Date</label>
                            <input type="date" name="date_search" value="{{ $dateSearch ?: $from->toDateString() }}" class="form-control form-control-sm">
                        </div>
                        <div class="col-auto"><a href="{{ route('returns.sales', array_filter(['tab' => 'sales', 'shop' => $shopId], fn ($value) => $value !== null && $value !== '')) }}" class="btn btn-sm btn-outline-secondary">All dates</a></div>
                    @else
                        <div class="col-sm-6 col-md-3">
                            <label class="form-label small mb-1">Find a date</label>
                            <input type="date" name="date_search" value="{{ $dateSearch }}" class="form-control form-control-sm">
                        </div>
                    @endif
                @elseif($tab === 'history')
                    @if($singleDateHistory)
                        <div class="col-6 col-md-2">
                            <label class="form-label small mb-1"><i class="bi bi-calendar3 me-1"></i>Date</label>
                            <input type="date" name="date_search" value="{{ $dateSearch ?: $from->toDateString() }}" class="form-control form-control-sm">
                        </div>
                        <div class="col-auto"><a href="{{ route('returns.sales', array_filter(['tab' => 'history', 'shop' => $shopId], fn ($value) => $value !== null && $value !== '')) }}" class="btn btn-sm btn-outline-secondary">All dates</a></div>
                    @else
                        <div class="col-sm-6 col-md-3">
                            <label class="form-label small mb-1">Find a date</label>
                            <input type="date" name="date_search" value="{{ $dateSearch }}" class="form-control form-control-sm">
                        </div>
                    @endif
                @else
                    <div class="col-6 col-md-2">
                        <label class="form-label small mb-1">From</label>
                        <input type="date" name="from" value="{{ $from->toDateString() }}" class="form-control form-control-sm">
                    </div>
                    <div class="col-6 col-md-2">
                        <label class="form-label small mb-1">To</label>
                        <input type="date" name="to" value="{{ $to->toDateString() }}" class="form-control form-control-sm">
                    </div>
                @endif
            </form>

            @if($tab === 'sales')
                @if(!$singleDateSales)
                    <div class="card border rounded-3 shadow-sm">
                        <div class="card-header sales-return-dates-header d-flex justify-content-between align-items-center flex-wrap gap-3">
                            <div class="d-flex align-items-center gap-3">
                                <span class="sales-return-dates-icon"><i class="bi bi-calendar2-week" aria-hidden="true"></i></span>
                                <div>
                                    <h5 class="mb-1 fw-bold">Sales by date</h5>
                                    <div class="small text-muted">Browse daily sales and open a date to find a sale to return</div>
                                </div>
                            </div>
                        </div>
                        <div class="table-responsive">
                            <table class="table table-hover align-middle text-center mb-0">
                                <thead class="table-light"><tr><th>Date</th><th>Sales</th><th>Total sold (Tsh)</th><th>Unpaid / credit (Tsh)</th><th></th></tr></thead>
                                <tbody>
                                    @forelse($dailySales as $day)
                                        @php $dayParams = ['date' => $day->sale_date, 'shop' => $shopId]; @endphp
                                        <tr>
                                            <td class="fw-semibold"><a class="text-decoration-none" href="{{ route('returns.sales.date-report', $dayParams) }}">{{ \Carbon\Carbon::parse($day->sale_date)->format('d M Y') }}</a></td>
                                            <td>{{ number_format($day->count) }}</td>
                                            <td>{{ number_format($day->total, 2) }}</td>
                                            <td class="{{ $day->credit > 0 ? 'text-danger' : '' }}">{{ number_format($day->credit, 2) }}</td>
                                            <td><a class="btn btn-sm btn-outline-primary" href="{{ route('returns.sales.date-report', $dayParams) }}" aria-label="View sales for {{ $day->sale_date }}" title="View sales for this date"><i class="bi bi-box-arrow-up-right" aria-hidden="true"></i></a></td>
                                        </tr>
                                    @empty
                                        <tr><td colspan="5" class="text-muted py-4">No sales found.</td></tr>
                                    @endforelse
                                </tbody>
                            </table>
                        </div>
                        <div class="card-body py-2">{{ $dailySales->links('pagination::bootstrap-4') }}</div>
                    </div>
                @else
                    <div class="d-flex justify-content-between align-items-center gap-2 mb-3">
                        <h5 class="mb-0 fw-bold">Sales for {{ $from->format('d M Y') }}</h5>
                        <a href="{{ route('returns.sales', array_filter(['tab' => 'sales', 'shop' => $shopId], fn ($value) => $value !== null && $value !== '')) }}" class="btn btn-sm btn-outline-secondary">All dates</a>
                    </div>
                <div class="table-responsive">
                    <table class="table table-bordered align-middle text-center mb-0">
                        <thead class="table-light">
                            <tr>
                                <th>Sale #</th>
                                <th>Date</th>
                                <th>Shop</th>
                                <th>Customer</th>
                                <th>Sold by</th>
                                <th>Items left</th>
                                <th>Total (Tsh)</th>
                                <th style="width:170px">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            @forelse($sales as $sale)
                                <tr>
                                    <td class="fw-semibold">#{{ $sale->id }}</td>
                                    <td class="text-nowrap">{{ $sale->created_at->format('d M Y H:i') }}</td>
                                    <td>{{ $sale->shop->name ?? '—' }}</td>
                                    <td>{{ $sale->customer->name ?? 'Walk-in' }}</td>
                                    <td>{{ $sale->staff->full_name ?? ($sale->admin->name ?? '—') }}</td>
                                    <td>{{ (int) $sale->items_left }}</td>
                                    <td>{{ number_format($sale->total, 2) }}</td>
                                    <td class="text-nowrap">
                                        <a href="{{ route('admin.sales.show', $sale->id) }}" class="btn btn-sm btn-outline-secondary" aria-label="View sale #{{ $sale->id }}"><i class="bi bi-eye"></i></a>
                                        @if($canReturn)
                                            <a href="{{ route('returns.sales.create', $sale->id) }}" class="btn btn-sm btn-danger">
                                                <i class="bi bi-arrow-return-left"></i> Return
                                            </a>
                                        @endif
                                    </td>
                                </tr>
                            @empty
                                <tr><td colspan="8" class="text-muted py-4">No sales found for this period{{ $search ? ' matching "' . $search . '"' : '' }}.</td></tr>
                            @endforelse
                        </tbody>
                    </table>
                </div>
                <div class="mt-3">{{ $sales->links('pagination::bootstrap-4') }}</div>
                @endif
            @elseif($singleDateHistory)
                <div class="d-flex justify-content-between align-items-center gap-2 mb-3">
                    <h5 class="mb-0 fw-bold">Returns for {{ $from->format('d M Y') }}</h5>
                    <a href="{{ route('returns.sales', array_filter(['tab' => 'history', 'shop' => $shopId], fn ($value) => $value !== null && $value !== '')) }}" class="btn btn-sm btn-outline-secondary">All dates</a>
                </div>
                <div class="table-responsive">
                    <table class="table table-bordered align-middle text-center mb-0">
                        <thead class="table-light">
                            <tr>
                                <th>Date</th>
                                <th>Shop</th>
                                <th>Product</th>
                                <th>Sale #</th>
                                <th>Qty</th>
                                <th>Refund (Tsh)</th>
                                <th>Reason</th>
                                <th>Processed by</th>
                            </tr>
                        </thead>
                        <tbody>
                            @forelse($returns as $return)
                                <tr>
                                    <td class="text-nowrap">{{ ($return->returned_at ?? $return->created_at)->format('d M Y H:i') }}</td>
                                    <td>{{ $return->shop->name ?? 'N/A' }}</td>
                                    <td class="text-start">{{ $return->product->name ?? 'Deleted product' }}</td>
                                    <td>
                                        @if($return->saleItem)
                                            <a href="{{ route('admin.sales.show', $return->saleItem->sale_id) }}">#{{ $return->saleItem->sale_id }}</a>
                                        @else
                                            —
                                        @endif
                                    </td>
                                    <td>{{ $return->quantity }}</td>
                                    <td>{{ number_format($return->amount, 2) }}</td>
                                    <td>{{ $return->reason ?: '—' }}</td>
                                    <td>{{ $return->processedBy->name ?? '—' }}</td>
                                </tr>
                            @empty
                                <tr><td colspan="8" class="text-muted py-4">No sales returns in this period.</td></tr>
                            @endforelse
                        </tbody>
                    </table>
                </div>
                <div class="mt-3">{{ $returns->links('pagination::bootstrap-4') }}</div>
            @else
                <div class="card border rounded-3 shadow-sm">
                    <div class="card-header sales-return-dates-header d-flex justify-content-between align-items-center flex-wrap gap-3">
                        <div class="d-flex align-items-center gap-3">
                            <span class="sales-return-dates-icon"><i class="bi bi-calendar2-week" aria-hidden="true"></i></span>
                            <div>
                                <h5 class="mb-1 fw-bold">Returns by date</h5>
                                <div class="small text-muted">Browse return totals and open a date to view its history</div>
                            </div>
                        </div>
                        <div class="small text-muted">Choose a date to filter automatically</div>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle text-center mb-0">
                            <thead class="table-light"><tr><th>Date</th><th>Returns</th><th>Units returned</th><th>Refunded (Tsh)</th><th></th></tr></thead>
                            <tbody>
                                @forelse($dailyReturns as $day)
                                    @php $dayParams = ['date' => $day->return_date, 'shop' => $shopId]; @endphp
                                    <tr>
                                        <td class="fw-semibold"><a class="text-decoration-none" href="{{ route('returns.sales.date-report', $dayParams) }}">{{ \Carbon\Carbon::parse($day->return_date)->format('d M Y') }}</a></td>
                                        <td>{{ number_format($day->count) }}</td>
                                        <td>{{ number_format($day->quantity) }}</td>
                                        <td>{{ number_format($day->amount, 2) }}</td>
                                        <td><a class="btn btn-sm btn-outline-primary" href="{{ route('returns.sales.date-report', $dayParams) }}" aria-label="View returns for {{ $day->return_date }}" title="View returns for this date"><i class="bi bi-box-arrow-up-right" aria-hidden="true"></i></a></td>
                                    </tr>
                                @empty
                                    <tr><td colspan="5" class="text-muted py-4">No returns found for that date.</td></tr>
                                @endforelse
                            </tbody>
                        </table>
                    </div>
                    <div class="card-body py-2">{{ $dailyReturns->links('pagination::bootstrap-4') }}</div>
                </div>
            @endif
        </div>
    </div>
</div>
@endsection

@push('styles')
<style>
    .returns-date-filters {
        padding: .85rem 1rem;
        border: 1px solid #e3e9f0;
        border-radius: .85rem;
        background: linear-gradient(115deg, #f8fbff, #fff 72%);
    }
    .returns-date-filters .form-label {
        color: #586779;
        font-size: .72rem;
        font-weight: 700;
        letter-spacing: .035em;
        text-transform: uppercase;
    }
    .returns-date-filters .form-select,
    .returns-date-filters .form-control {
        min-height: 38px;
        border-color: #dce4ed;
        border-radius: .6rem;
        background-color: #fff;
    }
    .sales-return-dates-header {
        padding: 1rem 1.25rem;
        border-bottom: 1px solid #e9edf2;
        background: linear-gradient(115deg, #f8fbff, #fff 70%);
    }
    .sales-return-dates-icon {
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
</style>
@endpush

@push('scripts')
<script>
    document.addEventListener('change', function (event) {
        const field = event.target;
        const form = field.closest('form[data-history-date-filter="true"], form[data-sales-date-filter="true"]');
        if (!form) return;
        const dateChanged = field.name === 'date_search';
        const shopChanged = field.name === 'shop';
        if (dateChanged || shopChanged) form.requestSubmit ? form.requestSubmit() : form.submit();
    });
</script>
@endpush
