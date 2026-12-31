

<!-- MAIN CONTENT -->
<div class="container-fluid mt-4">

    <!-- SUMMARY CARD -->
    <div class="card shadow-sm w-100">

        <!-- HEADER -->
        <div class="card-header bg-white d-flex justify-content-between align-items-center">
            <h5 class="mb-0">Shop: {{ $shop->name ?? 'double h cosmetics shop' }}</h5>
         
            <!-- Back Button -->
            <a href="{{ url()->previous() }}" class="btn btn-sm btn-secondary">
                &larr; Back
            </a>
        </div>

        <!-- BODY -->
        <div class="card-body">

            <!-- SUMMARY ROW -->
            <div class="row">

                <!-- TODAY -->
                <div class="col-md-4 mb-3">
            <div class="card border-warning h-100">
                <div class="card-header bg-warning text-white">Today</div>
                <div class="card-body p-2">
                    <table class="table table-sm mb-0">
                        <tr>
                            <td>Sales</td>
                            <td class="text-end">{{ number_format($todaySales, 2) }}</td>
                        </tr>
                        <tr>
                            <td>Expenses</td>
                            <td class="text-end">{{ number_format($todayExpenses, 2) }}</td>
                        </tr>
                        <tr>
                            <td>Credit (Debt)</td>
                            <td class="text-end text-danger">{{ number_format($dailyCredit ?? 0, 2) }}</td>
                        </tr>
                        <tr class="fw-bold">
                            <td class="{{ (float)$todayProfit < 0 ? 'text-danger' : 'text-success' }}">
                                {{ (float)$todayProfit < 0 ? 'Loss' : 'Profit' }}
                            </td>
                            <td class="text-end {{ (float)$todayProfit < 0 ? 'text-danger' : 'text-success' }}">
                                {{ number_format($todayProfit, 2) }}
                            </td>
                        </tr>
                    </table>
                </div>
            </div>
        </div>
                <!-- THIS MONTH -->
                <div class="col-md-4 mb-3">
    <div class="card border-warning h-100">
        <div class="card-header bg-warning text-white">{{ now()->format('Y, M') }}</div>
        <div class="card-body p-2">
            <table class="table table-sm mb-0">
                <tr>
                    <td>Sales</td>
                    <td class="text-end">{{ number_format($monthSales, 2) }}</td>
                </tr>
                <tr>
                    <td>Expenses</td>
                    <td class="text-end">{{ number_format($monthExpenses, 2) }}</td>
                </tr>
                <tr>
                    <td>Credit (Debt)</td>
                    <td class="text-end text-danger">{{ number_format($monthlyCredit ?? 0, 2) }}</td>
                </tr>
                <tr class="fw-bold">
                    <td class="{{ (float)$monthProfit < 0 ? 'text-danger' : 'text-success' }}">
                        {{ (float)$monthProfit < 0 ? 'Loss' : 'Profit' }}
                    </td>
                    <td class="text-end {{ (float)$monthProfit < 0 ? 'text-danger' : 'text-success' }}">
                        {{ number_format($monthProfit, 2) }}
                    </td>
                </tr>
            </table>
        </div>
    </div>
</div>

                <!-- CURRENT STOCK -->
                <div class="col-md-4 mb-3">
                    <div class="card border-warning h-100">
                        <div class="card-header bg-warning text-white">Current Stock</div>
                        <div class="card-body p-2">
                             <table class="table table-sm mb-0">
                                <tr>
                                    <td>Stock Value</td>
                                    <td class="text-end">{{ number_format($currentCapital, 2) }}</td>
                                </tr>
                                <tr>
                                    <td>Sales</td>
                                    <td class="text-end">{{ number_format($totalSales, 2) }}</td>
                                </tr>
                          <tr class="fw-bold">
                    <td class="{{ (float)$totalProfit < 0 ? 'text-danger' : 'text-success' }}">
                        {{ (float)$totalProfit < 0 ? 'Loss' : 'Profit' }}
                    </td>
                    <td class="text-end {{ (float)$totalProfit < 0 ? 'text-danger' : 'text-success' }}">
                        {{ number_format($totalProfit, 2) }}
                    </td>
                </tr>

                <tr>
            <td>Credit (Debt)</td>
            <td class="text-end text-danger">
                {{ number_format($totalCredit, 2) }}
            </td>
        </tr>


                            </table>
                        </div>
                    </div>
                </div>

            </div>

         <!-- STATUS FILTER -->
<div class="row mt-4">
    <div class="col-12">
        <!-- Status buttons -->
        <div class="btn-group mb-3" role="group" aria-label="Stock Status Filter">
            <button type="button" class="btn btn-outline-primary active" data-status="running">Running Out</button>
            <button type="button" class="btn btn-outline-primary" data-status="expiring">Expiring</button>
            <button type="button" class="btn btn-outline-primary" data-status="finished">Finished</button>
            <button type="button" class="btn btn-outline-primary" data-status="expired">Expired</button>
            <button type="button" class="btn btn-outline-primary" data-status="disposed">Disposed</button>
        </div>
    </div>
</div>

<!-- EXPORT + SEARCH -->
<div class="row mb-3">
    <div class="col-12 d-flex justify-content-between flex-wrap align-items-center">
        <!-- Export buttons -->
        <div class="btn-group mb-2">
            <button type="button" class="btn btn-success btn-sm" data-export="excel" data-export-table="#status-tables .status-table:not(.d-none) table" data-export-title="{{ ($shop->name ?? 'Shop') }} - Stock status"><i class="bi bi-file-earmark-excel"></i> Export Excel</button>
            <button type="button" class="btn btn-danger btn-sm" data-export="pdf" data-export-table="#status-tables .status-table:not(.d-none) table" data-export-title="{{ ($shop->name ?? 'Shop') }} - Stock status"><i class="bi bi-file-earmark-pdf"></i> Export PDF</button>
        </div>

        <!-- Search input -->
        <div class="mb-2" style="width: 200px;">
            <input type="text" id="summary-table-search" class="form-control form-control-sm" placeholder="Search product...">
        </div>
    </div>
</div>

<!-- STATUS TABLES -->
<div class="row">
    <div class="col-12">
        <div id="status-tables">
            <!-- Running Out -->
       <div class="status-table" data-status="running">
    <div class="table-responsive">
    <table class="table table-bordered table-sm">
        <thead class="table-primary h-100">
            <tr>
                <th>Item</th>
                <th>Stock</th>
                <th>Last Purchasing Price</th>
                <th>Last Selling Price</th>
            </tr>
        </thead>
        <tbody>
           @forelse ($runningOutProducts as $product)
                <tr>
                    <td>{{ $product->name }}</td>
                    <td>{{ $product->quantity }}</td>
                    <td>{{ $product->purchase_price }}</td>
                    <td>{{ $product->selling_price }}</td>
                </tr>
            @empty
                <tr>
                    <td colspan="4" class="text-center">No running out products found</td>
                </tr>
            @endforelse
        </tbody>
    </table>
    </div>
    <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mt-3">
        <small class="text-muted">Showing {{ $runningOutProducts->firstItem() ?? 0 }}–{{ $runningOutProducts->lastItem() ?? 0 }} of {{ $runningOutProducts->total() }} products</small>
        {{ $runningOutProducts->links('pagination::bootstrap-5') }}
    </div>
</div>


            <!-- Expiring -->
            <div class="status-table d-none" data-status="expiring">
                <div class="table-responsive">
                <table class="table table-bordered table-sm">
                    <thead class="table-primary h-100">
                        <tr>
                            <th>Item</th>
                            <th>Expiry Date</th>
                            <th>Stock</th>
                                    </tr>
                    </thead>
             <tbody>
            @forelse ($expiringProducts as $product)
                <tr>
                    <td>{{ $product->name }}</td>
                    <td>{{ \Carbon\Carbon::parse($product->expire_date)->format('Y-m-d') }}</td>
                    <td>{{ $product->quantity }}</td>
                </tr>
            @empty
                <tr>
                    <td colspan="3" class="text-center"> No products expiring in the next year</td>
                </tr>
            @endforelse
        </tbody>
                </table>
                </div>
                <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mt-3">
                    <small class="text-muted">Showing {{ $expiringProducts->firstItem() ?? 0 }}–{{ $expiringProducts->lastItem() ?? 0 }} of {{ $expiringProducts->total() }} products</small>
                    {{ $expiringProducts->links('pagination::bootstrap-5') }}
                </div>
            </div>

            <!-- Finished -->
            <div class="status-table d-none" data-status="finished">
                <div class="table-responsive">
                <table class="table table-bordered table-sm">
                   <thead class="table-primary h-100">
                        <tr>
                            <th>Item</th>
                            <th>Stock</th>
                                    </tr>
                    </thead>
            <tbody>
@forelse ($finishedProducts as $product)

    <tr>
        <td>{{ $product->name }}</td>
        <td>{{ $product->quantity }}</td>
    </tr>
@empty
    <tr>
        <td colspan="2" class="text-center">
            No finished products found
        </td>
    </tr>
@endforelse
</tbody>


                </table>
                </div>
                <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mt-3">
                    <small class="text-muted">Showing {{ $finishedProducts->firstItem() ?? 0 }}–{{ $finishedProducts->lastItem() ?? 0 }} of {{ $finishedProducts->total() }} products</small>
                    {{ $finishedProducts->links('pagination::bootstrap-5') }}
                </div>
            </div>

            <!-- Expired -->
            <div class="status-table d-none" data-status="expired">
                <div class="table-responsive">
                <table class="table table-bordered table-sm">
                      <thead class="table-primary h-100">
                        <tr>
                            <th>Item</th>
                            <th>Expiry Date</th>
                            <th>Stock</th>
                                    </tr>
                    </thead>
                <tbody>
            @forelse ($expiredProducts as $product)
                <tr>
                    <td>{{ $product->name }}</td>
                    <td>{{ \Carbon\Carbon::parse($product->expire_date)->format('Y-m-d') }}</td>
                    <td>{{ $product->quantity }}</td>
                </tr>
            @empty
                <tr>
                    <td colspan="3" class="text-center">No expired products found</td>
                </tr>
            @endforelse
        </tbody>
                </table>
                </div>
                <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mt-3">
                    <small class="text-muted">Showing {{ $expiredProducts->firstItem() ?? 0 }}–{{ $expiredProducts->lastItem() ?? 0 }} of {{ $expiredProducts->total() }} products</small>
                    {{ $expiredProducts->links('pagination::bootstrap-5') }}
                </div>
            </div>

            <!-- Disposed -->
            <div class="status-table d-none" data-status="disposed">
                <div class="table-responsive">
                <table class="table table-bordered table-sm">
                      <thead class="table-primary h-100">
                        <tr>
                            <th>Item</th>
                            <th>Disposed Date</th>
                            <th>Quantity</th>
                                    </tr>
                    </thead>
                    <tbody>
            @forelse ($disposedProducts as $product)
                <tr>
                    <td>{{ $product->name }}</td>
                    <td>{{ \Carbon\Carbon::parse($product->disposed_at)->format('Y-m-d') ?? 'N/A' }}</td>
                    <td>{{ $product->quantity }}</td>
                </tr>
            @empty
                <tr>
                    <td colspan="3" class="text-center">No disposed products found</td>
                </tr>
            @endforelse
        </tbody>
                </table>
                </div>
            </div>
        </div>
    </div>
</div>

        </div>
    </div>

</div>


@include('pages.shops._show_scripts')

@include('components.table_export')
