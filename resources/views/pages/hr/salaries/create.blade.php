@extends('main')

@section('title', 'Add Salary')

@section('content')
@include('pages.accounting.chart_of_accounts._styles')
@php $periodLabel = \Illuminate\Support\Carbon::createFromFormat('!Y-m', $period)->format('F Y'); @endphp
<div class="coa">

    {{-- ================= Header ================= --}}
    <div class="coa-hero plain">
        <div class="d-flex flex-wrap align-items-center gap-3">
            <div class="flex-grow-1">
                <div class="eyebrow"><i class="bi bi-person-vcard me-1"></i> Human Resource › Salary Payments</div>
                <h2>Add Salary</h2>
                <p>Enter a staff member's salary for the month. It waits for approval; once approved it is recorded in Accounts &amp; Finance, paid from the account you choose.</p>
            </div>
            <a href="{{ route('hr.salaries.index', ['period' => $period]) }}" class="btn btn-hero-ghost"><i class="bi bi-arrow-left me-1"></i> Back to salaries</a>
        </div>
    </div>

    <form method="POST" action="{{ route('hr.salaries.store') }}" class="coa-section p-4">
        @csrf

        <div class="row g-3 mb-3">
            <div class="col-lg-6">
                <label class="form-label" for="salStaff">Staff <span class="text-danger">*</span></label>
                <select name="staff_id" id="salStaff" class="form-select" required>
                    <option value="">Choose staff…</option>
                    @foreach($staff as $member)
                        <option value="{{ $member->id }}" data-wages="{{ (float) $member->wages }}"
                                @selected((string) old('staff_id', $selectedStaff) === (string) $member->id)>
                            {{ $member->full_name }} · {{ $member->workplaceLabel() }}{{ in_array($member->id, $paidIds) ? ' (already has a salary for ' . $periodLabel . ')' : '' }}
                        </option>
                    @endforeach
                </select>
                <div class="form-text" id="wagesHint"></div>
            </div>
            <div class="col-sm-6 col-lg-3">
                <label class="form-label" for="salPeriod">Month <span class="text-danger">*</span></label>
                <input type="month" name="period" id="salPeriod" class="form-control" value="{{ old('period', $period) }}" required>
            </div>
            <div class="col-sm-6 col-lg-3">
                <label class="form-label" for="salAmount">Amount (Tsh) <span class="text-danger">*</span></label>
                <input type="number" name="amount" id="salAmount" class="form-control" min="1" step="0.01" value="{{ old('amount') }}" required>
            </div>
        </div>

        <div class="row g-3 mb-4">
            @include('pages.accounting._paid_from', ['purpose' => 'expense_payment', 'selected' => null, 'class' => 'col-lg-6'])
            <div class="col-lg-6">
                <label class="form-label" for="salNote">Note</label>
                <input type="text" name="note" id="salNote" class="form-control" maxlength="255" value="{{ old('note') }}" placeholder="e.g. includes overtime">
            </div>
        </div>

        <div class="d-flex justify-content-end gap-2 border-top pt-3">
            <a href="{{ route('hr.salaries.index', ['period' => $period]) }}" class="btn btn-light">Cancel</a>
            <button type="submit" class="btn btn-coa"><i class="bi bi-check2 me-1"></i> Save salary</button>
        </div>
    </form>
</div>

<script>
document.addEventListener('DOMContentLoaded', function () {
    // Picking a staff member fills in their wages, until an amount is typed by hand.
    const staff = document.getElementById('salStaff');
    const amount = document.getElementById('salAmount');
    const hint = document.getElementById('wagesHint');
    let typed = amount.value !== '';
    amount.addEventListener('input', () => { typed = amount.value !== ''; });

    function pick() {
        const wages = parseFloat(staff.options[staff.selectedIndex]?.dataset.wages || 0);
        hint.textContent = wages > 0 ? 'Wages on record: Tsh ' + wages.toLocaleString() : (staff.value ? 'No wages on record for this staff member.' : '');
        if (!typed && wages > 0) amount.value = wages;
    }
    staff.addEventListener('change', pick);
    pick();
});
</script>
@endsection
