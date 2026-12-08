
@php
$shops = $shops ?? collect();
@endphp

@extends('main')

@section('title', 'Staff Dashboard')

@section('content')

    <meta name="csrf-token" content="{{ csrf_token() }}">

    <div class="container-fluid py-4">
            <div class="row g-4">
                <div class="col-12">
                    <div class="cat__core__widget p-3 h-100 rounded-3 shadow-sm" style="background:#fff;">

                        <!-- Top Bar -->
                        <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap">

                            <!-- Left: Search & Export -->
                            <div class="d-flex align-items-center mb-2">
                                <div style="margin-right:8px;">
                                    <input type="text" id="staffSearch" class="form-control form-control-sm" placeholder="Search staff...">
                                </div>
                                <div style="margin-right:8px;">
                                    <button type="button" class="btn btn-sm btn-success" data-export="excel" data-export-table=".staff-table" data-export-title="Staff list">Export Excel</button>
                                </div>
                                <div>
                                    <button type="button" class="btn btn-sm btn-danger" data-export="pdf" data-export-table=".staff-table" data-export-title="Staff list">Export PDF</button>
                                </div>
                            </div>

                            <!-- Right: Back & Add Staff -->
                            <div class="d-flex align-items-center mb-2">
                                <div style="margin-right:8px;">
                                    <a href="{{ url()->previous() }}" class="btn btn-secondary btn-sm">Back</a>
                                </div>
                                <div>
                                    <button class="btn btn-primary btn-sm" data-bs-toggle="modal" data-bs-target="#addStaffModal">
                                        Add Staff
                                    </button>
                                </div>
                            </div>

                        </div>

                        <!-- Staff Table -->
                        <div class="table-responsive">
                        <table class="table table-bordered text-center w-100 staff-table">
                            <thead class="table-warning text-uppercase">
                                <tr>
                                    <th>Name</th>
                                    <th>Phone</th>
                                    <th>Shop</th>
                                    <th>Role</th>
                                    <th>Wages</th>
                                    <th>Created</th>
                                    <th class="no-export">Action</th>
                                </tr>
                            </thead>
                            <tbody>
@php
    $totalWages = 0;
@endphp

@foreach($staff as $s)
    <tr>
        <td>{{ $s->first_name }} {{ $s->last_name }}</td>
        <td>{{ $s->phone }}</td>
        <td>{{ $s->shop->name ?? '-' }}</td>
        <td>
            {{ $s->role->name ?? '-' }}
            @if(mb_strtolower((string) $s->role?->name) === 'distributor')
                <form action="{{ route('staff.manage.remove-distributor', $s->id) }}" method="POST" class="d-flex gap-1 mt-2 justify-content-center">
                    @csrf
                    <select name="role_id" class="form-select form-select-sm" aria-label="New role for {{ $s->full_name }}" required>
                        <option value="">Choose replacement role</option>
                        @foreach($roles->reject(fn ($role) => mb_strtolower($role->name) === 'distributor') as $role)
                            <option value="{{ $role->id }}">{{ $role->name }}</option>
                        @endforeach
                    </select>
                    <button type="submit" class="btn btn-sm btn-outline-danger text-nowrap">Remove</button>
                </form>
            @endif
        </td>
        <td>{{ number_format($s->wages, 2) }}</td>
        <td>{{ $s->created_at->format('Y-m-d') }}</td>
        <td class="no-export">
    
            <a href="{{ route('staff.manage.edit', $s->id) }}" class="btn btn-sm btn-info">Edit</a>


        <form action="{{ route('staff.manage.destroy', $s->id) }}" method="POST" style="display:inline-block;">
            @csrf
            @method('DELETE')
            <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('Delete this staff?')">Delete</button>
        </form>

        </td>
    </tr>
    @php
        $totalWages += $s->wages;
    @endphp
@endforeach

<tr class="table-success">
    <td colspan="4"><strong>Total Wages</strong></td>
    <td><strong>{{ number_format($totalWages, 2) }}</strong></td>
    <td></td>
    <td class="no-export"></td>
</tr>
</tbody>

                        </table>
                        </div>

                    </div>
                </div>
            </div>
    </div>

    <!-- ================= ADD STAFF MODAL ================= -->
    <div class="modal fade" id="addStaffModal" tabindex="-1">
        <div class="modal-dialog modal-lg" style="margin-top:160px;">
            <div class="modal-content">

                <form method="POST" action="{{ route('staff.manage.store') }}">
                    @csrf

                    <div class="modal-header">
                        <h5 class="modal-title">Register Staff</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>

                    <div class="modal-body">

                        @if(session('success'))
                            <div class="alert alert-success">
                                {{ session('success') }}
                            </div>
                        @endif

                        @if($errors->any())
                            <div class="alert alert-danger">
                                <ul class="mb-0">
                                    @foreach($errors->all() as $error)
                                        <li>{{ $error }}</li>
                                    @endforeach
                                </ul>
                            </div>
                        @endif

                        <div class="row g-2 mb-2">
                            <div class="col-md-6">
                                <input type="text" name="first_name" class="form-control" placeholder="First Name" required>
                            </div>
                            <div class="col-md-6">
                                <input type="text" name="last_name" class="form-control" placeholder="Last Name" required>
                            </div>
                        </div>

                        <div class="row g-2 mb-2">
                            <div class="col-md-6">
                                <input type="text" name="phone" class="form-control" placeholder="Phone" required>
                            </div>
                            <div class="col-md-6">
                                <input type="email" name="email" class="form-control" placeholder="Email">
                            </div>
                        </div>

                        <div class="row g-2 mb-2">
                            <div class="col-md-6">
<select name="shop_id" class="form-control" required>
    <option value="">Select Shop</option>
    @foreach($shops as $shop)
        <option value="{{ $shop->id }}" {{ old('shop_id') == $shop->id ? 'selected' : '' }}>
            {{ $shop->name }}
        </option>
    @endforeach
</select>

                            </div>
                            <div class="col-md-6">
      <select name="role_id" class="form-control" required>
    <option value="">Select Role</option>
    @foreach ($roles as $role)
        <option value="{{ $role->id }}"
            {{ old('role_id') == $role->id ? 'selected' : '' }}>
            {{ ucfirst($role->name) }}
        </option>
    @endforeach
</select>


                            </div>
                        </div>

                        <div class="mb-3">
                            @include('pages.admin._shop_access', [
                                'prefix'      => 'new-staff',
                                'shops'       => $shops,
                                'mode'        => 'own',
                                'selected'    => [],
                                'withOwn'     => true,
                                'canGrantAll' => !auth()->user()->isShopRestricted(),
                            ])
                        </div>

                        <div class="row g-2">
                            <div class="col-md-6">
                                <input type="password" name="password" class="form-control" placeholder="Password" required>
                            </div>
                            <div class="col-md-6">
                                <input type="password" name="password_confirmation" class="form-control" placeholder="Confirm Password" required>
                            </div>
                        </div>

                    </div>

                    <div class="modal-footer">
                        <button type="submit" class="btn btn-success">Save Staff</button>
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    </div>

                </form>

            </div>
        </div>
    </div>

    <!-- SEARCH SCRIPT -->
    @include('pages.admin._staff_scripts')


@include('components.table_export')

@endsection
