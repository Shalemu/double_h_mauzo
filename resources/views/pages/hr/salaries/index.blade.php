@extends('main')

@section('title', 'Salary Payments')

@section('content')
@include('pages.accounting.chart_of_accounts._styles')
@include('pages.accounting.journal._styles')
@php
    $count = fn ($s) => (int) ($totals[$s]->count ?? 0);
    $amount = fn ($s) => (float) ($totals[$s]->amount ?? 0);
    $chip = [
        'pending' => ['Waiting approval', 'bi-hourglass-split'],
        'approved' => ['Approved', 'bi-check2-circle'],
        'rejected' => ['Rejected', 'bi-x-circle'],
        'cancelled' => ['Cancelled', 'bi-arrow-counterclockwise'],
    ];
@endphp
<style>
    .sal-chip { display:inline-flex; align-items:center; gap:.35rem; padding:.2rem .6rem; border-radius:999px; font-size:.75rem; font-weight:600; white-space:nowrap; }
    .sal-chip.pending { background:#fef3c7; color:#92400e; }
    .sal-chip.approved { background:#dcfce7; color:#166534; }
    .sal-chip.rejected { background:#fee2e2; color:#991b1b; }
    .sal-chip.cancelled { background:#e5e7eb; color:#374151; }
    /* All action buttons on one line, same height, whether or not they sit in a form. */
    .sal-actions { display:flex; gap:.35rem; justify-content:flex-end; align-items:center; flex-wrap:nowrap; }
    .sal-actions form { display:inline-flex; margin:0; }
    .sal-actions .btn { display:inline-flex; align-items:center; gap:.25rem; height:31px; white-space:nowrap; line-height:1; }
    .sal-note { font-size:.78rem; color:#6b7280; }
</style>

<div class="coa je">

    {{-- ================= Header ================= --}}
    <div class="coa-hero plain">
        <div class="d-flex flex-wrap align-items-center gap-3">
            <div class="flex-grow-1">
                <div class="eyebrow"><i class="bi bi-person-vcard me-1"></i> Human Resource</div>
                <h2>Salary Payments</h2>
                <p>Enter each staff member's salary for the month, then approve it. An approved salary is recorded in Accounts &amp; Finance as a wages expense, paid from the money account you choose.</p>
            </div>
            <div class="d-flex flex-wrap gap-2">
                @if($canManage && $hasAccounts)
                    <button type="button" class="btn btn-hero-ghost" data-bs-toggle="modal" data-bs-target="#prepareModal"><i class="bi bi-people me-1"></i> Prepare {{ $periodLabel }}</button>
                    <a href="{{ route('hr.salaries.create', ['period' => $period]) }}" class="btn btn-hero"><i class="bi bi-plus-lg me-1"></i> Add Salary</a>
                @endif
            </div>
        </div>
    </div>

    @unless($hasAccounts)
        <div class="alert alert-warning d-flex gap-2"><i class="bi bi-exclamation-triangle mt-1"></i>
            <div>There are no money accounts yet. Set up the <a href="{{ route('accounting.accounts.index') }}">Chart of Accounts</a> (cash, bank and mobile money under 1110) before entering salaries.</div>
        </div>
    @elseif(!$checking)
        <div class="alert alert-info d-flex gap-2"><i class="bi bi-info-circle mt-1"></i>
            <div>Automatic posting is off, so account balances are not checked. Approved salaries are still recorded in the ledger. Turn posting on in <a href="{{ route('accounting.posting.index') }}">Posting Settings</a> to have payments checked against balances.</div>
        </div>
    @endunless

    {{-- ================= Stats ================= --}}
    <div class="row g-3 mb-4">
        @foreach([
            ['Waiting approval', number_format($count('pending')) . ' · Tsh ' . number_format($amount('pending')), 'bi-hourglass-split', '#d97706'],
            ['Approved (TZS)', number_format($amount('approved')), 'bi-check2-circle', '#16a34a'],
            ['Staff paid', number_format($count('approved')) . ' of ' . number_format($staff->count()), 'bi-people', '#2563eb'],
            ['No salary yet', number_format($unpaid->count()), 'bi-person-dash', '#831619'],
        ] as [$label, $value, $icon, $color])
            <div class="col-6 col-xl-3">
                <div class="coa-stat">
                    <div class="icon" style="background:color-mix(in srgb, {{ $color }} 11%, transparent);color:{{ $color }}"><i class="bi {{ $icon }}"></i></div>
                    <div>
                        <div class="label">{{ $label }}</div>
                        <div class="value">{{ $value }}</div>
                    </div>
                </div>
            </div>
        @endforeach
    </div>

    {{-- ================= Filters ================= --}}
    <form method="GET" action="{{ route('hr.salaries.index') }}" class="je-filter row g-2 align-items-end mb-3">
        <div class="col-6 col-lg-2">
            <label class="form-label" for="fPeriod">Month</label>
            <input type="month" name="period" id="fPeriod" class="form-control" value="{{ $period }}">
        </div>
        <div class="col-6 col-lg-2">
            <label class="form-label" for="fStatus">Status</label>
            <select name="status" id="fStatus" class="form-select">
                <option value="">All</option>
                @foreach($chip as $key => [$text])
                    <option value="{{ $key }}" @selected($status === $key)>{{ $text }}</option>
                @endforeach
            </select>
        </div>
        <div class="col-12 col-lg-4">
            <label class="form-label" for="fSearch">Search staff</label>
            <div class="coa-search">
                <i class="bi bi-search"></i>
                <input type="search" name="q" id="fSearch" class="form-control" value="{{ $search }}" placeholder="Name or phone">
            </div>
        </div>
        <div class="col-12 col-lg-2 d-flex gap-2">
            <button type="submit" class="btn btn-coa flex-grow-1 text-nowrap"><i class="bi bi-funnel me-1"></i> Show</button>
            <a href="{{ route('hr.salaries.index') }}" class="btn coa-btn-soft" title="This month" aria-label="Reset filters"><i class="bi bi-arrow-counterclockwise"></i></a>
        </div>
        @if($canApprove && $count('pending'))
            <div class="col-12 col-lg-2">
                <button type="submit" form="approveAllForm" class="btn btn-success w-100 text-nowrap"><i class="bi bi-check2-all me-1"></i> Approve all ({{ $count('pending') }})</button>
            </div>
        @endif
    </form>
    @if($canApprove && $count('pending'))
        <form method="POST" action="{{ route('hr.salaries.approve-all') }}" id="approveAllForm" class="d-none"
              data-confirm="Approve all {{ $count('pending') }} salaries waiting for {{ $periodLabel }} (Tsh {{ number_format($amount('pending'), 2) }})? Each is recorded in the ledger and paid from its account." data-confirm-button="Approve all">
            @csrf
            <input type="hidden" name="period" value="{{ $period }}">
        </form>
    @endif

    {{-- ================= List ================= --}}
    <div class="coa-section">
        <div class="table-responsive">
            <table class="table coa-table align-middle">
                <thead>
                    <tr>
                        <th>Staff</th>
                        <th>Month</th>
                        <th class="text-end">Amount (TZS)</th>
                        <th>Paid from</th>
                        <th>Status</th>
                        <th class="text-end">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse($salaries as $salary)
                        @php [$chipText, $chipIcon] = $chip[$salary->status] ?? [ucfirst($salary->status), 'bi-dot']; @endphp
                        <tr>
                            <td class="min-w-0">
                                <div class="fw-semibold">{{ $salary->staffName() }}</div>
                                <div class="je-sub">{{ $salary->staff?->workplaceLabel() ?? 'Removed staff' }} · entered by {{ $salary->creator?->full_name ?: ($salary->creator?->name ?? 'System') }}</div>
                                @if($salary->note)<div class="sal-note"><i class="bi bi-chat-left-text me-1"></i>{{ $salary->note }}</div>@endif
                            </td>
                            <td class="text-nowrap">{{ $salary->periodLabel() }}</td>
                            <td class="text-end je-amount">{{ number_format($salary->amount, 2) }}</td>
                            <td>{{ $salary->paidFrom?->name ?? 'Default account' }}</td>
                            <td>
                                <span class="sal-chip {{ $salary->status }}"><i class="bi {{ $chipIcon }}"></i> {{ $chipText }}</span>
                                @if($salary->isApproved() || $salary->status === 'cancelled')
                                    <div class="je-sub mt-1">
                                        {{ $salary->approver?->full_name ?: ($salary->approver?->name ?? '') }}{{ $salary->approved_at ? ' · ' . $salary->approved_at->format('d M Y, H:i') : '' }}
                                        @if($salary->journalEntry && $canLedger)
                                            · <a href="{{ route('accounting.journal.show', $salary->journal_entry_id) }}">{{ $salary->journalEntry->entry_number }}</a>
                                        @endif
                                    </div>
                                @endif
                                @if($salary->status_reason)<div class="sal-note mt-1">{{ $salary->status_reason }}</div>@endif
                            </td>
                            <td>
                                <div class="sal-actions">
                                    @if($salary->isPending() && $canApprove)
                                        <form method="POST" action="{{ route('hr.salaries.approve', $salary) }}"
                                              data-confirm="Approve Tsh {{ number_format($salary->amount, 2) }} for {{ $salary->staffName() }} ({{ $salary->periodLabel() }})? It is recorded in the ledger and paid from {{ $salary->paidFrom?->name ?? 'the default account' }}." data-confirm-button="Approve">
                                            @csrf
                                            <button class="btn btn-sm btn-success text-nowrap"><i class="bi bi-check2"></i> Approve</button>
                                        </form>
                                        <button type="button" class="btn btn-sm btn-outline-danger js-reason" data-action="{{ route('hr.salaries.reject', $salary) }}"
                                                data-title="Reject salary for {{ $salary->staffName() }}" data-button="Reject"><i class="bi bi-x"></i> Reject</button>
                                    @endif
                                    @if($salary->isApproved() && $canApprove)
                                        <button type="button" class="btn btn-sm btn-outline-secondary js-reason" data-action="{{ route('hr.salaries.cancel', $salary) }}"
                                                data-title="Cancel approved salary for {{ $salary->staffName() }}" data-button="Cancel salary"
                                                data-help="The ledger entry is reversed and the money goes back to {{ $salary->paidFrom?->name ?? 'the account' }}."><i class="bi bi-arrow-counterclockwise"></i> Cancel</button>
                                    @endif
                                    @if(in_array($salary->status, ['pending', 'rejected'], true) && $canManage)
                                        <form method="POST" action="{{ route('hr.salaries.destroy', $salary) }}" data-confirm="Delete this salary entry for {{ $salary->staffName() }}?" data-confirm-button="Delete">
                                            @csrf @method('DELETE')
                                            <button class="btn btn-sm btn-light" title="Delete" aria-label="Delete"><i class="bi bi-trash"></i></button>
                                        </form>
                                    @endif
                                </div>
                            </td>
                        </tr>
                    @empty
                        <tr><td colspan="6">
                            <div class="coa-empty">
                                <i class="bi bi-wallet2"></i>
                                <div class="fw-semibold">No salaries for {{ $periodLabel }}</div>
                                <small>
                                    @if($canManage && $unpaidWithWages->isNotEmpty())
                                        Use "Prepare {{ $periodLabel }}" to add {{ $unpaidWithWages->count() }} staff from their wages, or add one with "Add Salary".
                                    @else
                                        Add a salary with "Add Salary".
                                    @endif
                                </small>
                            </div>
                        </td></tr>
                    @endforelse
                </tbody>
            </table>
        </div>
        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 px-3 py-3 border-top">
            <div class="je-sub">Showing {{ $salaries->firstItem() ?? 0 }} to {{ $salaries->lastItem() ?? 0 }} of {{ number_format($salaries->total()) }}</div>
            @if($salaries->hasPages())<div class="je-pager">{{ $salaries->onEachSide(1)->links('pagination::bootstrap-5') }}</div>@endif
        </div>
    </div>
</div>

@if($canManage && $hasAccounts)
    {{-- Prepare the month from staff wages --}}
    <div class="modal fade" id="prepareModal" tabindex="-1" aria-labelledby="prepareModalTitle" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <form method="POST" action="{{ route('hr.salaries.prepare') }}" class="modal-content">
                @csrf
                <input type="hidden" name="period" value="{{ $period }}">
                <div class="modal-header">
                    <h5 class="modal-title" id="prepareModalTitle">Prepare salaries for {{ $periodLabel }}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    @if($unpaidWithWages->isEmpty())
                        <p class="mb-0 text-muted">Every staff member with wages already has a salary for {{ $periodLabel }}. Staff without wages set can be added one by one with "Add Salary".</p>
                    @else
                        <p>A pending salary is added for each of these {{ $unpaidWithWages->count() }} staff, at their wages. You can delete or reject any before approving.</p>
                        <ul class="list-group mb-3">
                            @foreach($unpaidWithWages as $member)
                                <li class="list-group-item d-flex justify-content-between"><span>{{ $member->full_name }}</span><strong>Tsh {{ number_format($member->wages, 2) }}</strong></li>
                            @endforeach
                            <li class="list-group-item d-flex justify-content-between bg-light"><span>Total</span><strong>Tsh {{ number_format($unpaidWithWages->sum('wages'), 2) }}</strong></li>
                        </ul>
                        @include('pages.accounting._paid_from', ['purpose' => 'expense_payment', 'selected' => null, 'class' => 'mb-0'])
                    @endif
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Close</button>
                    @if($unpaidWithWages->isNotEmpty())
                        <button type="submit" class="btn btn-coa"><i class="bi bi-people me-1"></i> Prepare {{ $unpaidWithWages->count() }} salaries</button>
                    @endif
                </div>
            </form>
        </div>
    </div>
@endif

@if($canApprove)
    {{-- Reject / cancel: asks for the reason --}}
    <div class="modal fade" id="reasonModal" tabindex="-1" aria-labelledby="reasonModalTitle" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <form method="POST" action="" class="modal-content" id="reasonForm">
                @csrf
                <div class="modal-header">
                    <h5 class="modal-title" id="reasonModalTitle"></h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p class="text-muted small d-none" id="reasonHelp"></p>
                    <label class="form-label" for="reasonText">Reason <span class="text-danger">*</span></label>
                    <input type="text" name="reason" id="reasonText" class="form-control" maxlength="255" required>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Close</button>
                    <button type="submit" class="btn btn-danger" id="reasonButton"></button>
                </div>
            </form>
        </div>
    </div>
@endif

<script>
document.addEventListener('DOMContentLoaded', function () {
    // Reject / cancel buttons open the reason dialog for that salary.
    const modalEl = document.getElementById('reasonModal');
    if (modalEl) {
        const modal = new bootstrap.Modal(modalEl);
        document.querySelectorAll('.js-reason').forEach(function (btn) {
            btn.addEventListener('click', function () {
                document.getElementById('reasonForm').action = btn.dataset.action;
                document.getElementById('reasonModalTitle').textContent = btn.dataset.title;
                document.getElementById('reasonButton').textContent = btn.dataset.button;
                const help = document.getElementById('reasonHelp');
                help.textContent = btn.dataset.help || '';
                help.classList.toggle('d-none', !btn.dataset.help);
                document.getElementById('reasonText').value = '';
                modal.show();
                setTimeout(() => document.getElementById('reasonText').focus(), 300);
            });
        });
    }
});
</script>
@endsection
