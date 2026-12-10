@extends('main')

@section('title', $category->exists ? 'Edit Account Category' : 'New Account Category')

@section('content')
@include('pages.accounting.chart_of_accounts._styles')
@php
    $editing = $category->exists;
    // A default category keeps its name and normal balance: the chart is built on them.
    $lockDefault = $editing && $category->is_default;
    $theme = $category->theme();
    $balance = old('normal_balance', $category->normal_balance);
@endphp
<div class="coa">
    <div class="coa-hero py-4">
        <div class="d-flex flex-wrap align-items-center gap-3">
            <div class="flex-grow-1">
                <div class="eyebrow"><i class="bi bi-journal-bookmark me-1"></i> Chart of Accounts</div>
                <h2>{{ $editing ? 'Edit ' . $category->name : 'New Account Category' }}</h2>
                <p>Categories are the top level of the chart: every account belongs to one.</p>
            </div>
            <a href="{{ route('accounting.accounts.index', ['tab' => 'categories']) }}" class="btn btn-hero-ghost"><i class="bi bi-arrow-left me-1"></i> Back to chart</a>
        </div>
    </div>

    @if($errors->any())
        <div class="alert alert-danger rounded-3">
            <div class="fw-semibold mb-1"><i class="bi bi-exclamation-triangle me-1"></i> Please fix the following:</div>
            <ul class="mb-0">@foreach($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul>
        </div>
    @endif

    <form method="POST" action="{{ $editing ? route('accounting.categories.update', $category) : route('accounting.categories.store') }}">
        @csrf
        @if($editing) @method('PUT') @endif

        <div class="row g-4">
            <div class="col-xl-8">
                <div class="coa-section">
                    <div class="coa-section-head">
                        <div class="icon" style="background:{{ $theme['soft'] }};color:{{ $theme['color'] }}"><i class="bi {{ $theme['icon'] }}"></i></div>
                        <div>
                            <h6>Category details</h6>
                            <p>Its code, name and the side its accounts normally carry their balance on</p>
                        </div>
                    </div>
                    <div class="coa-section-body">
                        <div class="row g-3">
                            <div class="col-md-4">
                                <label for="categoryCode" class="form-label">Code</label>
                                <input type="text" name="code" id="categoryCode" class="form-control fw-semibold @error('code') is-invalid @enderror" maxlength="20"
                                       value="{{ old('code', $category->code) }}" placeholder="e.g. 6000" required>
                                <div class="form-text">Accounts in it use codes starting from this one.</div>
                            </div>
                            <div class="col-md-8">
                                <label for="categoryName" class="form-label">Name</label>
                                <input type="text" name="name" id="categoryName" class="form-control @error('name') is-invalid @enderror" maxlength="100"
                                       value="{{ old('name', $category->name) }}" placeholder="e.g. Other Comprehensive Income" @readonly($lockDefault) required>
                                @if($lockDefault)<div class="form-text"><i class="bi bi-lock"></i> A default category keeps its name.</div>@endif
                            </div>
                        </div>

                        <label class="form-label mt-3">Normal balance</label>
                        <div class="row g-3">
                            @foreach(['debit' => ['Debit', 'Assets and expenses: increases are debits.', 'bi-arrow-down-left-circle', 'text-primary'],
                                      'credit' => ['Credit', 'Liabilities, equity and income: increases are credits.', 'bi-arrow-up-right-circle', 'text-success']] as $value => [$label, $hint, $icon, $color])
                                <div class="col-md-6">
                                    <label class="coa-choice {{ $balance === $value ? 'checked' : '' }} {{ $lockDefault ? 'locked' : '' }}">
                                        <input type="radio" name="normal_balance" value="{{ $value }}" @checked($balance === $value) @disabled($lockDefault && $balance !== $value)>
                                        <div class="title"><i class="bi {{ $icon }} {{ $color }}"></i> {{ $label }}</div>
                                        <div class="hint">{{ $hint }}</div>
                                    </label>
                                </div>
                            @endforeach
                        </div>
                        @if($lockDefault)<div class="form-text"><i class="bi bi-lock"></i> A default category keeps its normal balance.</div>@endif

                        <div class="row g-3 mt-1">
                            <div class="col-md-4">
                                <label for="categoryStatus" class="form-label">Status</label>
                                <select name="status" id="categoryStatus" class="form-select">
                                    <option value="active" @selected(old('status', $category->status) === 'active')>Active</option>
                                    <option value="inactive" @selected(old('status', $category->status) === 'inactive')>Inactive</option>
                                </select>
                            </div>
                            <div class="col-md-8">
                                <label for="categoryDescription" class="form-label">Description <span class="text-muted fw-normal">(optional)</span></label>
                                <input type="text" name="description" id="categoryDescription" class="form-control" maxlength="255"
                                       value="{{ old('description', $category->description) }}" placeholder="What kind of accounts go here?">
                            </div>
                        </div>
                    </div>
                </div>

                <div class="coa-form-actions">
                    <a href="{{ route('accounting.accounts.index', ['tab' => 'categories']) }}" class="btn btn-light border">Cancel</a>
                    <button type="submit" class="btn btn-coa"><i class="bi bi-check-circle me-1"></i> {{ $editing ? 'Save changes' : 'Save category' }}</button>
                </div>
            </div>

            <div class="col-xl-4">
                <div class="coa-preview" style="--pv-color:{{ $theme['color'] }};--pv-soft:{{ $theme['soft'] }}">
                    <div class="coa-preview-card">
                        <div class="coa-preview-top">
                            <div class="code">{{ $editing ? $category->code : 'New category' }}</div>
                            <div class="name">{{ $editing ? $category->name : 'Top level of the chart' }}</div>
                        </div>
                        <div class="coa-path">
                            <div class="small text-muted fw-semibold text-uppercase mb-2" style="letter-spacing:.06em">How the chart is built</div>
                            <div class="coa-path-step current"><span class="ico"><i class="bi bi-collection"></i></span><span><strong>Category</strong> — e.g. 1000 Assets</span></div>
                            <div class="coa-path-line"></div>
                            <div class="coa-path-step"><span class="ico"><i class="bi bi-folder2-open"></i></span><span><strong>Parent account</strong> — e.g. 1100 Cash</span></div>
                            <div class="coa-path-line"></div>
                            <div class="coa-path-step"><span class="ico"><i class="bi bi-journal-text"></i></span><span><strong>Child account</strong> — e.g. 1101 Cash on Hand</span></div>
                        </div>
                        @if($editing)
                            <div class="coa-facts">
                                <div><div class="k">Accounts</div><div class="v">{{ $category->accounts_count }}</div></div>
                                <div><div class="k">Kind</div><div class="v">{{ $category->is_default ? 'Default' : 'Added' }}</div></div>
                            </div>
                        @endif
                    </div>
                </div>
            </div>
        </div>
    </form>
</div>
@endsection

@push('scripts')
<script>
document.querySelectorAll('input[name="normal_balance"]').forEach(function (input) {
    input.addEventListener('change', function () {
        document.querySelectorAll('input[name="normal_balance"]').forEach(i => i.closest('.coa-choice').classList.toggle('checked', i.checked));
    });
});
</script>
@endpush
