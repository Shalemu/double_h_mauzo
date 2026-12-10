@extends('main')

@section('title', 'Journal Entry ' . $entry->entry_number)

@section('content')
@include('pages.accounting.chart_of_accounts._styles')
@include('pages.accounting.journal._styles')
@php
    $canReverse = auth()->user()?->hasPermission('journal.create')
        && $entry->status === \App\Models\JournalEntry::POSTED
        && $entry->isManual();
    $canLedger = auth()->user()?->hasPermission('ledger.view');
    $debit = $entry->lines->sum('debit');
    $credit = $entry->lines->sum('credit');
@endphp
<div class="coa je">

    {{-- ================= Header ================= --}}
    <div class="coa-hero">
        <div class="d-flex flex-wrap align-items-center gap-3">
            <div class="flex-grow-1">
                <div class="eyebrow"><i class="bi bi-journal-text me-1"></i> Journal entry · {{ $entry->entry_date->format('d M Y') }}</div>
                <h2 class="d-flex flex-wrap align-items-center gap-2">
                    {{ $entry->entry_number }}
                    <span class="coa-status {{ $entry->status === 'posted' ? 'on' : '' }}" style="font-size:14px"><span class="dot"></span>{{ ucfirst($entry->status) }}</span>
                </h2>
                <p>{{ $entry->description }}</p>
            </div>
            <div class="d-flex flex-wrap gap-2">
                @if($sourceUrl)
                    <a href="{{ $sourceUrl }}" class="btn btn-hero-ghost"><i class="bi bi-box-arrow-up-right me-1"></i> Open {{ strtolower($entry->sourceLabel()) }}</a>
                @endif
                @if($canReverse)
                    <button type="button" class="btn btn-outline-danger" data-bs-toggle="modal" data-bs-target="#reverseModal"><i class="bi bi-arrow-counterclockwise me-1"></i> Reverse entry</button>
                @endif
                <a href="{{ route('accounting.journal.index') }}" class="btn btn-hero-ghost"><i class="bi bi-arrow-left me-1"></i> Journal Entries</a>
            </div>
        </div>
    </div>

    @if($errors->any())
        <div class="alert alert-danger">{{ $errors->first() }}</div>
    @endif

    @if($entry->reversedBy)
        <div class="je-note warn mb-3">
            <i class="bi bi-arrow-counterclockwise"></i>
            <div>
                Reversed by <a href="{{ route('accounting.journal.show', $entry->reversedBy) }}">{{ $entry->reversedBy->entry_number }}</a>
                on {{ $entry->reversedBy->entry_date->format('d M Y') }}.
                @if($entry->reversal_reason)<div class="small">Reason: {{ $entry->reversal_reason }}</div>@endif
            </div>
        </div>
    @elseif($entry->reversalOf)
        <div class="je-note info mb-3">
            <i class="bi bi-info-circle"></i>
            <div>This entry reverses <a href="{{ route('accounting.journal.show', $entry->reversalOf) }}">{{ $entry->reversalOf->entry_number }}</a>: {{ $entry->reversalOf->description }}</div>
        </div>
    @endif
    @if($entry->isAutomatic() && $entry->status === 'posted')
        <div class="je-note info mb-3">
            <i class="bi bi-lightning-charge"></i>
            <div>Posted automatically. To correct it, change the {{ strtolower($entry->sourceLabel()) }} itself: the ledger follows.</div>
        </div>
    @endif

    {{-- ================= Facts ================= --}}
    <div class="row g-3 mb-4">
        @foreach([
            ['Amount (TZS)', number_format($entry->total, 2)],
            ['Source', $entry->sourceLabel() . ($entry->isAutomatic() && $entry->source_id ? ' #' . $entry->source_id : '')],
            ['Reference', $entry->reference ?: '–'],
            ['Shop', $entry->shop?->name ?? '–'],
            ['Recorded by', $entry->creatorName() . ' · ' . $entry->created_at->format('d M Y, H:i')],
        ] as [$label, $value])
            <div class="col-6 col-lg">
                <div class="je-fact"><div class="k">{{ $label }}</div><div class="v">{{ $value }}</div></div>
            </div>
        @endforeach
    </div>

    {{-- ================= Lines ================= --}}
    <div class="coa-section">
        <div class="coa-section-head">
            <div class="icon" style="background:rgba(22,163,74,.1);color:#16a34a"><i class="bi bi-list-columns-reverse"></i></div>
            <div>
                <h6>Lines</h6>
                <p>{{ $entry->lines->count() }} lines · debits and credits balance.</p>
            </div>
        </div>
        <div class="table-responsive">
            <table class="table coa-table align-middle">
                <thead>
                    <tr><th>Account</th><th>Memo</th><th class="text-end">Debit</th><th class="text-end">Credit</th></tr>
                </thead>
                <tbody>
                    @foreach($entry->lines as $line)
                        <tr>
                            <td>
                                @if($canLedger)
                                    <a href="{{ route('accounting.ledger.index', ['account' => $line->account_id, 'date_from' => $entry->entry_date->copy()->startOfMonth()->toDateString(), 'date_to' => $entry->entry_date->copy()->endOfMonth()->toDateString()]) }}"
                                       class="fw-semibold je-num" title="Open this account's ledger">{{ $line->account?->code }} · {{ $line->account?->name }}</a>
                                @else
                                    <div class="fw-semibold">{{ $line->account?->code }} · {{ $line->account?->name }}</div>
                                @endif
                                <div class="je-sub">{{ $line->account?->category?->name }}</div>
                            </td>
                            <td class="text-muted">{{ $line->memo ?: '–' }}</td>
                            <td class="text-end je-amount je-dr">{{ $line->debit > 0 ? number_format($line->debit, 2) : '' }}</td>
                            <td class="text-end je-amount je-cr">{{ $line->credit > 0 ? number_format($line->credit, 2) : '' }}</td>
                        </tr>
                    @endforeach
                </tbody>
                <tfoot>
                    <tr style="background:var(--bs-tertiary-bg)">
                        <td colspan="2" class="fw-bold">Total</td>
                        <td class="text-end je-amount">{{ number_format($debit, 2) }}</td>
                        <td class="text-end je-amount">{{ number_format($credit, 2) }}</td>
                    </tr>
                </tfoot>
            </table>
        </div>
    </div>
</div>

@if($canReverse)
    <div class="modal fade" id="reverseModal" tabindex="-1" aria-labelledby="reverseTitle" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <form method="POST" action="{{ route('accounting.journal.reverse', $entry) }}" class="modal-content" style="border-radius:16px">
                @csrf
                <div class="modal-header border-0 pb-0">
                    <h5 class="modal-title fw-bold" id="reverseTitle">Reverse {{ $entry->entry_number }}?</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p class="text-muted small">An equal and opposite entry is posted to cancel this one. The original stays in the ledger, marked reversed.</p>
                    <label class="form-label fw-semibold" for="reversalDate">Reversal date</label>
                    <input type="date" name="reversal_date" id="reversalDate" class="form-control mb-3" value="{{ old('reversal_date', now()->toDateString()) }}" min="{{ $entry->entry_date->toDateString() }}" required>
                    <label class="form-label fw-semibold" for="reversalReason">Reason</label>
                    <input type="text" name="reason" id="reversalReason" class="form-control" maxlength="255" value="{{ old('reason') }}" placeholder="e.g. Posted to the wrong account" required>
                </div>
                <div class="modal-footer border-0 pt-0">
                    <button type="button" class="btn coa-btn-soft" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-danger" style="border-radius:10px;font-weight:600"><i class="bi bi-arrow-counterclockwise me-1"></i> Reverse entry</button>
                </div>
            </form>
        </div>
    </div>
@endif
@endsection
