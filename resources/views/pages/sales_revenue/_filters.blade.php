{{-- Shop + date-range filter shared by the Sales & Revenue pages. --}}
<form method="GET" class="row g-2 align-items-end mb-3 {{ !empty($singleDayReport) ? 'sales-report-filter sales-report-filter--single-day' : '' }}" data-auto-apply-dates="{{ !empty($autoApply) ? 'true' : 'false' }}" data-single-day-report="{{ !empty($singleDayReport) ? 'true' : 'false' }}">
    <div class="col-sm-6 col-md-3 {{ !empty($singleDayReport) ? 'sales-report-filter-field' : '' }}">
        <label class="form-label small mb-1">
            @if(!empty($singleDayReport))<i class="bi bi-shop me-1" aria-hidden="true"></i>@endif
            Shop
        </label>
        <select name="shop" class="form-select form-select-sm">
            <option value="">All shops</option>
            @foreach($shops as $shop)
                <option value="{{ $shop->id }}" {{ ((string) $shopId === (string) $shop->id) ? 'selected' : '' }}>{{ $shop->name }}</option>
            @endforeach
        </select>
    </div>
    @if(!empty($singleDayReport))
        <div class="col-6 col-md-2 sales-report-filter-field">
            <label class="form-label small mb-1"><i class="bi bi-calendar3 me-1" aria-hidden="true"></i>Date</label>
            <div class="sales-report-date-value"><i class="bi bi-calendar-check me-2" aria-hidden="true"></i>{{ $from->format('d/m/Y') }}</div>
        </div>
    @else
        @include('components.financial_year_picker')
        <div class="col-6 col-md-2">
            <label class="form-label small mb-1">From</label>
            <input type="date" name="from" value="{{ $from->toDateString() }}" class="form-control form-control-sm">
        </div>
        <div class="col-6 col-md-2">
            <label class="form-label small mb-1">To</label>
            <input type="date" name="to" value="{{ $to->toDateString() }}" class="form-control form-control-sm">
        </div>
    @endif
    @isset($search)
        <div class="col-sm-6 col-md-3">
            <label class="form-label small mb-1">Product</label>
            <input type="search" name="q" value="{{ $search }}" class="form-control form-control-sm" placeholder="Search product...">
        </div>
    @endisset
    @if(empty($autoApply))
        <div class="col-auto">
            <button class="btn btn-sm btn-primary"><i class="bi bi-funnel"></i> Apply</button>
        </div>
    @endif
</form>
@if(!empty($autoApply) || !empty($singleDayReport))
    <script>
        document.addEventListener('change', function (event) {
            const field = event.target;
            const form = field.closest('form[data-auto-apply-dates]');
            if (!form) return;
            const isDateChange = form.dataset.autoApplyDates === 'true' && ['from', 'to'].includes(field.name);
            const isShopChange = form.dataset.singleDayReport === 'true' && field.name === 'shop';
            if (isDateChange || isShopChange) form.requestSubmit ? form.requestSubmit() : form.submit();
        });
    </script>
@endif
