@extends('main')

@section('title', 'Customers')

@section('content')

<div class="container-fluid py-4">
        <div class="row g-4">
            <div class="col-12">
                <div class="cat__core__widget p-3 h-100 bg-white">

                    {{-- Summary Cards --}}
                    <div class="row mb-4">
                        <div class="col-md-4">
                            <div class="card text-center shadow-sm">
                                <div class="card-body">
                                    <h6>Total Customers</h6>
                                    <h4 class="text-primary">{{ $customers->count() }}</h4>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card text-center shadow-sm">
                                <div class="card-body">
                                    <h6>Total Paid (All Shops)</h6>
                                    <h4 class="text-success">{{ number_format($customers->sum('total_paid')) }}</h4>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card text-center shadow-sm">
                                <div class="card-body">
                                    <h6>Total Outstanding Debt</h6>
                                    <h4 class="text-danger">{{ number_format($customers->sum('total_debt')) }}</h4>
                                </div>
                            </div>
                        </div>
                    </div>

                    {{-- Top Bar --}}
                    <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap">
                        <input type="text"
                               id="customerSearch"
                               class="form-control form-control-sm w-25"
                               placeholder="Search customer...">

                        <div class="d-flex gap-2">
                            @if(auth()->user()?->hasPermission('customers.create'))
                                <button type="button" class="btn btn-primary btn-sm" data-bs-toggle="modal" data-bs-target="#addCustomerModal">
                                    <i class="bi bi-person-plus"></i> Add Customer
                                </button>
                            @endif
                            <a href="{{ route('dashboard.admin') }}" class="btn btn-secondary btn-sm">
                                <i class="fa fa-arrow-left"></i> Back
                            </a>
                        </div>
                    </div>

                    {{-- Customers Table --}}
                    <div class="table-responsive">
                        <table class="table table-bordered table-hover align-middle text-center staff-table">
                            <thead class="table-warning text-uppercase">
                                <tr>
                                    <th>#</th>
                                    <th>Name</th>
                                    <th>Phone</th>
                                    <th>Shop</th>
                                    <th>Total Purchases</th>
                                    <th>Total Paid</th>
                                    <th>Outstanding Debt</th>
                                    <th>Status</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                @forelse($customers as $index => $customer)
                                    <tr>
                                        <td>{{ $index + 1 }}</td>
                                        <td>
                                            <a href="{{ route('customers.show', $customer->id) }}" class="text-primary fw-bold">
                                                {{ $customer->name }}
                                            </a>
                                        </td>
                                        <td>{{ $customer->phone ?? '-' }}</td>
                                        <td>{{ $customer->shop->name ?? '-' }}</td>
                                        <td>{{ number_format($customer->total_purchases ?? 0) }}</td>
                                        <td>{{ number_format($customer->total_paid ?? 0) }}</td>
                                        <td>{{ number_format($customer->total_debt ?? 0) }}</td>
                                        <td>
                                            @if(($customer->total_debt ?? 0) > 0)
                                                <span class="badge bg-danger">In Debt</span>
                                            @else
                                                <span class="badge bg-success">Clear</span>
                                            @endif
                                        </td>
                                        <td>
                                            <a href="{{ route('customers.show', $customer->id) }}" class="btn btn-sm btn-outline-primary">
                                                <i class="bi bi-eye"></i> View
                                            </a>
                                        </td>
                                    </tr>
                                @empty
                                    <tr>
                                        <td colspan="9">No customers found</td>
                                    </tr>
                                @endforelse
                            </tbody>
                        </table>
                    </div>

                </div>
            </div>
        </div>
</div>

@if(auth()->user()?->hasPermission('customers.create'))
{{-- Add Customer --}}
<div class="modal fade" id="addCustomerModal" tabindex="-1" aria-labelledby="addCustomerTitle" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <form method="POST" action="{{ route('customers.store') }}" class="modal-content">
            @csrf
            <div class="modal-header">
                <h5 class="modal-title" id="addCustomerTitle"><i class="bi bi-person-plus me-1"></i> Add Customer</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                @if($errors->any())
                    <div class="alert alert-danger py-2">@foreach($errors->all() as $error)<div>{{ $error }}</div>@endforeach</div>
                @endif
                <div class="mb-3">
                    <label class="form-label" for="custName">Name <span class="text-danger">*</span></label>
                    <input type="text" name="name" id="custName" class="form-control" maxlength="255" value="{{ old('name') }}" required>
                </div>
                <div class="row g-3 mb-3">
                    <div class="col-sm-6">
                        <label class="form-label" for="custPhone">Phone</label>
                        <input type="tel" name="phone" id="custPhone" class="form-control" maxlength="20" value="{{ old('phone') }}" placeholder="e.g. 0712 345 678">
                    </div>
                    <div class="col-sm-6">
                        <label class="form-label" for="custShop">Shop <span class="text-danger">*</span></label>
                        <select name="shop_id" id="custShop" class="form-select" required>
                            <option value="">Choose shop…</option>
                            @foreach($shops as $shop)
                                <option value="{{ $shop->id }}" @selected((string) old('shop_id', session('active_shop_id') ?? ($shops->count() === 1 ? $shop->id : '')) === (string) $shop->id)>{{ $shop->name }}</option>
                            @endforeach
                        </select>
                    </div>
                </div>
                <div class="row g-3 mb-3">
                    <div class="col-sm-6">
                        <label class="form-label" for="custEmail">Email</label>
                        <input type="email" name="email" id="custEmail" class="form-control" maxlength="255" value="{{ old('email') }}">
                    </div>
                    <div class="col-sm-6">
                        <label class="form-label" for="custDob">Date of birth</label>
                        <input type="date" name="date_of_birth" id="custDob" class="form-control" max="{{ now()->subDay()->toDateString() }}" value="{{ old('date_of_birth') }}">
                        <div class="form-text">Optional, for birthday SMS wishes.</div>
                    </div>
                </div>
                <div>
                    <label class="form-label" for="custAddress">Address</label>
                    <textarea name="address" id="custAddress" class="form-control" rows="2" maxlength="500">{{ old('address') }}</textarea>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                <button type="submit" class="btn btn-primary"><i class="bi bi-check2"></i> Save Customer</button>
            </div>
        </form>
    </div>
</div>
@if($errors->any())
    {{-- Back from a refused save: reopen the form with what was typed. --}}
    <script>document.addEventListener('DOMContentLoaded', () => new bootstrap.Modal(document.getElementById('addCustomerModal')).show());</script>
@endif
@endif

{{-- Search --}}
<script>
document.getElementById('customerSearch').addEventListener('keyup', function () {
    let filter = this.value.toUpperCase();
    document.querySelectorAll('.staff-table tbody tr').forEach(row => {
        row.style.display =
            row.textContent.toUpperCase().includes(filter) ? '' : 'none';
    });
});
</script>

@endsection
