@extends('main')

@section('title', 'Posting Settings')

@section('content')
@include('pages.accounting.chart_of_accounts._styles')
@php
    $totalCount = $sources->sum('count');
    $totalPosted = $sources->sum('posted');
    $totalWaiting = $sources->filter(fn ($s) => $s['enabled'])->sum('waiting');
    $totalAmount = $sources->sum('amount');
    $percent = $totalCount ? (int) floor($totalPosted * 100 / $totalCount) : 0;
    $goLiveLabel = $goLive ? date('d M Y', strtotime($goLive)) : null;
    $live = $enabled && $goLive;
@endphp
<div class="coa post">

    {{-- ================= Header ================= --}}
    <div class="coa-hero">
        <div class="d-flex flex-wrap align-items-center gap-3">
            <div class="flex-grow-1">
                <div class="eyebrow"><i class="bi bi-gear-wide-connected me-1"></i> Accounting</div>
                <h2>Posting Settings</h2>
                <p>Sales, purchases, supplier payments and expenses post themselves to the ledger as they are saved, from the go-live date on, using the accounts in Account Mapping.</p>
            </div>
            <div class="d-flex flex-wrap align-items-center gap-2">
                <span class="post-chip {{ $live ? 'on' : '' }}">
                    <span class="dot"></span>
                    {{ $live ? 'Live since ' . $goLiveLabel : ($goLive ? 'Switched off' : 'Not started') }}
                </span>
                <a href="{{ route('accounting.mapping.index') }}" class="btn btn-hero-ghost"><i class="bi bi-diagram-3 me-1"></i> Account Mapping</a>
            </div>
        </div>
    </div>

    {{-- ================= Notices ================= --}}
    @if(!$goLive)
        <div class="post-note warn mb-3">
            <i class="bi bi-info-circle"></i>
            <div>
                <strong>Automatic posting is not set up yet, so nothing is in the ledger.</strong>
                @if($totalCount)
                    {{ number_format($totalCount) }} records dated from {{ date('d M Y', strtotime($suggestedGoLive)) }} are ready to post
                    ({{ $sources->filter(fn ($s) => $s['count'])->map(fn ($s) => number_format($s['count']) . ' ' . strtolower($s['title']))->implode(', ') }}).
                @endif
                To start: check the go-live date, switch automatic posting <strong>On</strong>, click <strong>Save settings</strong>, then click <strong>Post existing records</strong>.
            </div>
        </div>
    @elseif(!$enabled && $totalWaiting)
        <div class="post-note warn mb-3">
            <i class="bi bi-pause-circle"></i>
            <div><strong>Automatic posting is switched off.</strong> {{ number_format($totalWaiting) }} records since {{ $goLiveLabel }} are not in the ledger. Switch it on and save, then click <strong>Post existing records</strong>.</div>
        </div>
    @endif
    @if($emptyBoxes)
        <div class="post-note warn mb-3">
            <i class="bi bi-exclamation-circle"></i>
            <div><strong>{{ $emptyBoxes }} mapping {{ Str::plural('box', $emptyBoxes) }} still empty.</strong> Anything that needs {{ $emptyBoxes === 1 ? 'it' : 'them' }} is posted to Suspense. <a href="{{ route('accounting.mapping.index') }}">Finish the mapping</a></div>
        </div>
    @endif
    @if(abs($suspense) >= 0.01)
        <div class="post-note warn mb-3">
            <i class="bi bi-question-circle"></i>
            <div><strong>{{ number_format($suspense) }} TZS is sitting in Suspense.</strong> Map the missing accounts, then move it out with a journal entry.</div>
        </div>
    @endif
    @if(session('posting_failures'))
        <div class="post-note danger mb-3">
            <i class="bi bi-x-octagon"></i>
            <div>
                <strong>These could not be posted</strong>
                <ul class="mb-1 ps-3 small">@foreach(session('posting_failures') as $failure)<li>{{ $failure }}</li>@endforeach</ul>
                <div class="small">Usually an account is missing or inactive. Check <a href="{{ route('accounting.mapping.index') }}">Account Mapping</a>, then post again.</div>
            </div>
        </div>
    @endif

    {{-- ================= Summary ================= --}}
    <div class="row g-3 mb-4">
        @foreach([
            [$goLive ? 'Records since go-live' : 'Records since ' . date('d M Y', strtotime($suggestedGoLive)), number_format($totalCount), 'bi-collection', '#2563eb'],
            ['Posted', number_format($totalPosted), 'bi-check2-circle', '#16a34a'],
            ['Waiting', number_format($totalWaiting), 'bi-hourglass-split', '#d97706'],
            ['Amount posted (TZS)', number_format($totalAmount), 'bi-cash-stack', '#831619'],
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

    {{-- ================= Settings ================= --}}
    <form method="POST" action="{{ route('accounting.posting.update') }}" id="postingForm">
        @csrf
        @method('PUT')
        <div class="coa-section">
            <div class="coa-section-head">
                <div class="icon" style="background:rgba(131,22,25,.09);color:#831619"><i class="bi bi-toggles"></i></div>
                <div class="flex-grow-1">
                    <h6>Automatic posting</h6>
                    <p>When it is on, each record below posts as soon as it is saved, and a change to it later is corrected in the ledger.</p>
                </div>
                <div class="form-check form-switch post-switch m-0">
                    <input class="form-check-input" type="checkbox" role="switch" name="enabled" value="1" id="postEnabled" @checked($enabled)>
                    <label class="form-check-label fw-semibold" for="postEnabled" id="postEnabledLabel">{{ $enabled ? 'On' : 'Off' }}</label>
                </div>
            </div>

            <div class="coa-section-body border-bottom">
                <div class="row g-3 align-items-end">
                    <div class="col-md-5 col-lg-4">
                        <label class="form-label" for="goLive">Go-live date</label>
                        <input type="date" name="go_live_date" id="goLive" class="form-control @error('go_live_date') is-invalid @enderror"
                               value="{{ old('go_live_date', $goLive ?? $suggestedGoLive) }}" required>
                        @error('go_live_date')<div class="invalid-feedback">{{ $message }}</div>@enderror
                    </div>
                    <div class="col-md-7 col-lg-8">
                        <div class="post-hint">
                            <i class="bi bi-info-circle"></i>
                            Records dated on or after this day are posted; older ones never are. Usually the first day of the financial year{{ $goLive ? '' : ' (suggested: ' . date('d M Y', strtotime($suggestedGoLive)) . ')' }}.
                        </div>
                    </div>
                </div>
            </div>

            <div class="table-responsive">
                <table class="table coa-table post-table align-middle">
                    <thead>
                        <tr>
                            <th style="width:70px">Post</th>
                            <th>What is posted</th>
                            <th style="width:220px">Posted</th>
                            <th class="text-end" style="width:100px">Waiting</th>
                            <th class="text-end" style="width:150px">Amount (TZS)</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach($sources as $key => $source)
                            @php $p = $source['count'] ? (int) floor($source['posted'] * 100 / $source['count']) : 0; @endphp
                            <tr class="post-row {{ $source['enabled'] ? '' : 'is-off' }}">
                                <td>
                                    <div class="form-check form-switch m-0">
                                        <input class="form-check-input js-source" type="checkbox" role="switch" name="sources[]" value="{{ $key }}"
                                               id="src-{{ $key }}" @checked($source['enabled']) aria-label="Post {{ $source['title'] }}">
                                    </div>
                                </td>
                                <td>
                                    <label class="d-flex align-items-center gap-3 m-0" for="src-{{ $key }}" style="cursor:pointer">
                                        <span class="post-icon"><i class="bi {{ $source['icon'] }}"></i></span>
                                        <span class="min-w-0">
                                            <span class="d-block fw-semibold">{{ $source['title'] }}</span>
                                            <span class="d-block post-desc">{{ $source['description'] }}</span>
                                        </span>
                                    </label>
                                </td>
                                <td>
                                    <div class="small mb-1"><strong>{{ number_format($source['posted']) }}</strong> <span class="text-muted">of {{ number_format($source['count']) }} {{ $source['unit'] }}</span></div>
                                    <div class="post-bar"><span style="width:{{ $p }}%"></span></div>
                                </td>
                                <td class="text-end">
                                    @if($source['waiting'])
                                        <span class="post-waiting">{{ number_format($source['waiting']) }}</span>
                                    @else
                                        <span class="text-muted">–</span>
                                    @endif
                                </td>
                                <td class="text-end fw-semibold">{{ number_format($source['amount']) }}</td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>

            <div class="coa-section-body d-flex flex-wrap align-items-center gap-2 border-top">
                <div class="post-hint flex-grow-1">
                    <i class="bi bi-lightbulb"></i>
                    Fixed expenses are not posted: they are monthly amounts, not payments. A record shows as waiting when it was made before posting was switched on, or has nothing to post.
                </div>
                <button type="submit" class="btn btn-coa"><i class="bi bi-check2 me-1"></i> Save settings</button>
            </div>
        </div>
    </form>

    {{-- ================= Actions ================= --}}
    <div class="row g-3 mb-4">
        <div class="col-lg-6">
            <div class="post-action h-100">
                <span class="step">1</span>
                <div class="flex-grow-1">
                    <h6>Post existing records</h6>
                    <p>For records saved before automatic posting was switched on, from {{ $goLiveLabel ?? 'the go-live date' }}. Records already posted are left alone, so nothing is posted twice.</p>
                    <form method="POST" action="{{ route('accounting.posting.post-existing') }}" class="js-busy" data-confirm-button="Yes, post them"
                          data-confirm="Post every waiting sale, purchase, supplier payment and expense from {{ $goLiveLabel ?? 'the go-live date' }}? Nothing is posted twice.">
                        @csrf
                        <button type="submit" class="btn btn-coa" @disabled(!$live || !$totalWaiting)>
                            <i class="bi bi-send-check me-1"></i> Post existing records{{ $live && $totalWaiting ? ' (' . number_format($totalWaiting) . ')' : '' }}
                        </button>
                    </form>
                    @unless($live)<div class="small text-muted mt-2">Switch automatic posting on and save first.</div>@endunless
                </div>
            </div>
        </div>
        <div class="col-lg-6">
            <div class="post-action h-100">
                <span class="step danger">2</span>
                <div class="flex-grow-1">
                    <h6>Start fresh</h6>
                    <p>On the real go-live day, after testing: removes automatic entries dated before {{ $goLiveLabel ?? 'the go-live date' }}. Manual entries stay.</p>
                    <form method="POST" action="{{ route('accounting.posting.start-fresh') }}" data-confirm-button="Yes, remove them"
                          data-confirm="Remove {{ $automaticBefore }} automatic {{ Str::plural('entry', $automaticBefore) }} dated before {{ $goLiveLabel ?? 'the go-live date' }}? This cannot be undone.">
                        @csrf
                        <button type="submit" class="btn btn-outline-danger" @disabled(!$goLive || !$automaticBefore)>
                            <i class="bi bi-trash3 me-1"></i> Remove {{ $automaticBefore }} {{ Str::plural('entry', $automaticBefore) }}
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    {{-- ================= Latest postings ================= --}}
    <div class="coa-section">
        <div class="coa-section-head">
            <div class="icon" style="background:rgba(37,99,235,.09);color:#2563eb"><i class="bi bi-journal-text"></i></div>
            <div class="flex-grow-1">
                <h6>Latest postings</h6>
                <p>The last entries written to the ledger. Click one to see its lines.</p>
            </div>
            @if(auth()->user()?->hasPermission('journal.view'))
                <a href="{{ route('accounting.journal.index') }}" class="btn coa-btn-soft"><i class="bi bi-journal-text me-1"></i> All journal entries</a>
            @endif
        </div>
        @if($recent->isEmpty())
            <div class="coa-empty"><i class="bi bi-journal"></i> Nothing has been posted yet.</div>
        @else
            <div class="table-responsive">
                <table class="table coa-table align-middle">
                    <thead>
                        <tr>
                            <th>Entry</th>
                            <th>Date</th>
                            <th>Source</th>
                            <th>Description</th>
                            <th class="text-end">Amount</th>
                            <th class="text-end">Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach($recent as $entry)
                            <tr class="post-entry" data-bs-toggle="collapse" data-bs-target="#je-{{ $entry->id }}" role="button" aria-expanded="false">
                                <td class="fw-semibold text-nowrap"><i class="bi bi-chevron-right post-caret me-1"></i>{{ $entry->entry_number }}</td>
                                <td class="text-nowrap">{{ $entry->entry_date->format('d M Y') }}</td>
                                <td><span class="coa-pill">{{ $entry->sourceLabel() }}</span></td>
                                <td>{{ $entry->description }}</td>
                                <td class="text-end fw-semibold">{{ number_format($entry->total) }}</td>
                                <td class="text-end">
                                    <span class="coa-status {{ $entry->status === 'posted' ? 'on' : '' }}"><span class="dot"></span>{{ ucfirst($entry->status) }}</span>
                                </td>
                            </tr>
                            <tr class="collapse post-lines" id="je-{{ $entry->id }}">
                                <td colspan="6">
                                    <table class="table table-sm mb-0">
                                        <thead><tr><th>Account</th><th>Memo</th><th class="text-end">Debit</th><th class="text-end">Credit</th></tr></thead>
                                        <tbody>
                                            @foreach($entry->lines as $line)
                                                <tr>
                                                    <td>{{ $line->account?->code }} · {{ $line->account?->name }}</td>
                                                    <td class="text-muted">{{ $line->memo }}</td>
                                                    <td class="text-end">{{ $line->debit > 0 ? number_format($line->debit, 2) : '' }}</td>
                                                    <td class="text-end">{{ $line->credit > 0 ? number_format($line->credit, 2) : '' }}</td>
                                                </tr>
                                            @endforeach
                                        </tbody>
                                    </table>
                                    @if($entry->reversal_reason)
                                        <div class="small text-muted mt-2"><i class="bi bi-arrow-counterclockwise me-1"></i>Reversed: {{ $entry->reversal_reason }}</div>
                                    @endif
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
        @endif
    </div>
</div>
@endsection

@push('styles')
<style>
.post-chip { display: inline-flex; align-items: center; gap: 7px; font-size: 13px; font-weight: 600; padding: 7px 13px; border: 1px solid var(--coa-border); border-radius: 999px; background: var(--coa-card); color: var(--coa-muted); }
.post-chip .dot { width: 8px; height: 8px; border-radius: 50%; background: #94a3b8; }
.post-chip.on { color: #15803d; }
.post-chip.on .dot { background: #16a34a; box-shadow: 0 0 0 3px rgba(22, 163, 74, .18); }
.post-note { display: flex; gap: 12px; align-items: flex-start; padding: 12px 16px; border-radius: 12px; border: 1px solid; font-size: 13.5px; }
.post-note > i { font-size: 17px; line-height: 1.2; }
.post-note.warn { background: rgba(245, 158, 11, .08); border-color: rgba(245, 158, 11, .35); color: #92400e; }
.post-note.danger { background: rgba(220, 38, 38, .06); border-color: rgba(220, 38, 38, .3); color: #991b1b; }
.post-note a { color: inherit; font-weight: 700; }
.post-switch .form-check-input { width: 2.6em; height: 1.35em; cursor: pointer; }
.post-switch .form-check-label { min-width: 26px; margin-left: 4px; padding-top: 2px; }
.form-switch .form-check-input:checked { background-color: var(--coa-brand); border-color: var(--coa-brand); }
.post-hint { font-size: 13px; color: var(--coa-muted); }
.post-hint i { margin-right: 4px; }
.post-table td { padding-top: 14px; padding-bottom: 14px; }
.post-row.is-off td:not(:first-child) { opacity: .5; }
.post-icon { width: 38px; height: 38px; border-radius: 10px; display: inline-flex; align-items: center; justify-content: center; background: rgba(131, 22, 25, .08); color: var(--coa-brand); font-size: 17px; flex-shrink: 0; }
.post-desc { font-size: 12.5px; color: var(--coa-muted); max-width: 620px; }
.post-bar { height: 6px; border-radius: 999px; background: var(--bs-secondary-bg); overflow: hidden; }
.post-bar span { display: block; height: 100%; border-radius: 999px; background: linear-gradient(90deg, var(--coa-brand), #c2410c); }
.post-waiting { display: inline-block; font-weight: 700; font-size: 12.5px; padding: 2px 10px; border-radius: 999px; background: rgba(245, 158, 11, .14); color: #b45309; }
.post-action { display: flex; gap: 14px; background: var(--coa-card); border: 1px solid var(--coa-border); border-radius: var(--coa-radius); padding: 18px 20px; }
.post-action h6 { font-weight: 700; margin-bottom: 4px; }
.post-action p { font-size: 13px; color: var(--coa-muted); margin-bottom: 12px; }
.post-action .btn { border-radius: 10px; font-weight: 600; }
.post-action .step { width: 30px; height: 30px; border-radius: 50%; display: flex; align-items: center; justify-content: center; flex-shrink: 0; font-weight: 700; font-size: 13px; border: 1.5px solid var(--coa-brand); color: var(--coa-brand); }
.post-action .step.danger { border-color: #dc2626; color: #dc2626; }
.post-entry { cursor: pointer; }
.post-entry:hover { background: var(--bs-tertiary-bg); }
.post-caret { display: inline-block; font-size: 11px; color: var(--coa-muted); transition: transform .15s; }
.post-entry[aria-expanded="true"] .post-caret { transform: rotate(90deg); }
.post-lines > td { background: var(--bs-tertiary-bg); padding: 10px 18px 14px 40px !important; }
.post-lines .table { background: transparent; --bs-table-bg: transparent; font-size: 13px; }
.min-w-0 { min-width: 0; }
</style>
@endpush

@push('scripts')
<script>
(function () {
    var master = document.getElementById('postEnabled');
    var label = document.getElementById('postEnabledLabel');
    if (master) master.addEventListener('change', function () { label.textContent = master.checked ? 'On' : 'Off'; });

    document.querySelectorAll('.js-source').forEach(function (box) {
        box.addEventListener('change', function () { box.closest('.post-row').classList.toggle('is-off', !box.checked); });
    });

    // Posting many records takes a moment: show it. On the document, so it
    // runs only once the confirm dialog has let the form through.
    document.addEventListener('submit', function (e) {
        var form = e.target;
        if (!form.classList || !form.classList.contains('js-busy') || e.defaultPrevented) return;
        var button = form.querySelector('button[type=submit]');
        setTimeout(function () {
            button.disabled = true;
            button.innerHTML = '<span class="spinner-border spinner-border-sm me-1"></span> Posting…';
        }, 0);
    });
})();
</script>
@endpush
