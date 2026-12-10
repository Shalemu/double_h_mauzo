@extends('main')

@section('title', 'New Journal Entry')

@section('content')
@include('pages.accounting.chart_of_accounts._styles')
@include('pages.accounting.journal._styles')
@php
    $oldLines = array_values(old('lines', [[], []]));
    if (count($oldLines) < 2) $oldLines = array_pad($oldLines, 2, []);

    $accountOptions = function ($selected = null) use ($accounts) {
        $html = '<option value="">Choose an account…</option>';
        foreach ($accounts as $group => $groupAccounts) {
            $html .= '<optgroup label="' . e($group) . '">';
            foreach ($groupAccounts as $account) {
                $html .= '<option value="' . $account->id . '"' . ((string) $selected === (string) $account->id ? ' selected' : '') . '>'
                    . e($account->code . ' · ' . $account->name) . '</option>';
            }
            $html .= '</optgroup>';
        }
        return $html;
    };
@endphp
<div class="coa je">

    {{-- ================= Header ================= --}}
    <div class="coa-hero">
        <div class="d-flex flex-wrap align-items-center gap-3">
            <div class="flex-grow-1">
                <div class="eyebrow"><i class="bi bi-journal-plus me-1"></i> Accounting · Journal Entries</div>
                <h2>New Journal Entry</h2>
                <p>Record a transaction by hand: opening balances, owner's capital, bank charges, corrections. Total debits must equal total credits.</p>
            </div>
            <a href="{{ route('accounting.journal.index') }}" class="btn btn-hero-ghost"><i class="bi bi-arrow-left me-1"></i> Journal Entries</a>
        </div>
    </div>

    @if($accounts->isEmpty())
        <div class="je-note warn mb-3">
            <i class="bi bi-exclamation-circle"></i>
            <div>There are no accounts you can post to by hand yet. In the <a href="{{ route('accounting.accounts.index') }}">Chart of Accounts</a>, set <strong>Allow manual posting</strong> on the child accounts you need.</div>
        </div>
    @endif

    @if($errors->any())
        <div class="alert alert-danger d-flex gap-2 align-items-start" role="alert">
            <i class="bi bi-exclamation-octagon mt-1"></i>
            <div>@foreach($errors->all() as $error)<div>{{ $error }}</div>@endforeach</div>
        </div>
    @endif

    <form method="POST" action="{{ route('accounting.journal.store') }}" id="journalForm">
        @csrf

        {{-- ================= Details ================= --}}
        <div class="coa-section">
            <div class="coa-section-head">
                <div class="icon" style="background:rgba(37,99,235,.09);color:#2563eb"><i class="bi bi-card-text"></i></div>
                <div>
                    <h6>Entry details</h6>
                    <p>When it happened and what it is for.</p>
                </div>
            </div>
            <div class="coa-section-body">
                <div class="row g-3">
                    <div class="col-md-4">
                        <label class="form-label" for="entryDate">Entry date</label>
                        <input type="date" name="entry_date" id="entryDate" class="form-control @error('entry_date') is-invalid @enderror" value="{{ old('entry_date', now()->toDateString()) }}" required>
                    </div>
                    <div class="col-md-8">
                        <label class="form-label" for="entryReference">Reference <span class="text-muted fw-normal">(optional)</span></label>
                        <input type="text" name="reference" id="entryReference" class="form-control" maxlength="100" value="{{ old('reference') }}" placeholder="e.g. receipt, invoice or bank slip number">
                    </div>
                    <div class="col-12">
                        <label class="form-label" for="entryDescription">Description</label>
                        <input type="text" name="description" id="entryDescription" class="form-control @error('description') is-invalid @enderror" maxlength="255" value="{{ old('description') }}" placeholder="e.g. Owner's capital deposited to CRDB" required>
                    </div>
                </div>
            </div>
        </div>

        {{-- ================= Lines ================= --}}
        <div class="coa-section">
            <div class="coa-section-head">
                <div class="icon" style="background:rgba(22,163,74,.1);color:#16a34a"><i class="bi bi-list-columns-reverse"></i></div>
                <div>
                    <h6>Debit &amp; credit lines</h6>
                    <p>Each line goes to one account, as a debit or a credit. Only child accounts that allow manual posting are listed.</p>
                </div>
            </div>
            <div class="table-responsive">
                <table class="table coa-table je-lines mb-0">
                    <thead>
                        <tr>
                            <th style="min-width:290px">Account</th>
                            <th style="min-width:180px">Memo <span class="text-lowercase fw-normal">(optional)</span></th>
                            <th class="text-end" style="width:170px">Debit</th>
                            <th class="text-end" style="width:170px">Credit</th>
                            <th style="width:50px"></th>
                        </tr>
                    </thead>
                    <tbody id="lineRows">
                        @foreach($oldLines as $index => $line)
                            <tr class="je-line">
                                <td><select name="lines[{{ $index }}][account_id]" class="form-select je-account">{!! $accountOptions($line['account_id'] ?? null) !!}</select></td>
                                <td><input type="text" name="lines[{{ $index }}][memo]" class="form-control" maxlength="255" value="{{ $line['memo'] ?? '' }}"></td>
                                <td><input type="number" name="lines[{{ $index }}][debit]" class="form-control text-end je-debit" min="0" step="0.01" value="{{ $line['debit'] ?? '' }}" placeholder="0.00"></td>
                                <td><input type="number" name="lines[{{ $index }}][credit]" class="form-control text-end je-credit" min="0" step="0.01" value="{{ $line['credit'] ?? '' }}" placeholder="0.00"></td>
                                <td class="text-end"><button type="button" class="coa-icon-btn danger je-remove" title="Remove line" aria-label="Remove line"><i class="bi bi-x-lg"></i></button></td>
                            </tr>
                        @endforeach
                    </tbody>
                    <tfoot>
                        <tr>
                            <td colspan="2">
                                <button type="button" class="btn coa-btn-soft" id="addLine"><i class="bi bi-plus-lg me-1"></i> Add line</button>
                            </td>
                            <td class="text-end"><div class="je-sub">Total debit</div><div class="je-total je-dr" id="totalDebit">0.00</div></td>
                            <td class="text-end"><div class="je-sub">Total credit</div><div class="je-total je-cr" id="totalCredit">0.00</div></td>
                            <td></td>
                        </tr>
                    </tfoot>
                </table>
            </div>
        </div>

        <template id="lineTemplate">
            <tr class="je-line">
                <td><select name="lines[__i__][account_id]" class="form-select je-account">{!! $accountOptions() !!}</select></td>
                <td><input type="text" name="lines[__i__][memo]" class="form-control" maxlength="255"></td>
                <td><input type="number" name="lines[__i__][debit]" class="form-control text-end je-debit" min="0" step="0.01" placeholder="0.00"></td>
                <td><input type="number" name="lines[__i__][credit]" class="form-control text-end je-credit" min="0" step="0.01" placeholder="0.00"></td>
                <td class="text-end"><button type="button" class="coa-icon-btn danger je-remove" title="Remove line" aria-label="Remove line"><i class="bi bi-x-lg"></i></button></td>
            </tr>
        </template>

        <div class="d-flex flex-wrap justify-content-end align-items-center gap-2 mb-5">
            <span class="je-balance idle me-auto" id="balanceBadge"></span>
            <span class="je-sub" id="saveHint"></span>
            <a href="{{ route('accounting.journal.index') }}" class="btn coa-btn-soft px-4">Cancel</a>
            <button type="submit" class="btn btn-coa px-4" id="postEntry"><i class="bi bi-check2-circle me-1"></i> Post entry</button>
        </div>
    </form>
</div>
@endsection

@push('scripts')
<script>
(function () {
    var rows = document.getElementById('lineRows');
    var template = document.getElementById('lineTemplate');
    var next = rows.querySelectorAll('.je-line').length;
    var money = function (n) { return n.toLocaleString(undefined, { minimumFractionDigits: 2, maximumFractionDigits: 2 }); };

    function refresh() {
        var debit = 0, credit = 0, filled = 0;
        rows.querySelectorAll('.je-line').forEach(function (row) {
            var d = parseFloat(row.querySelector('.je-debit').value) || 0;
            var c = parseFloat(row.querySelector('.je-credit').value) || 0;
            debit += d; credit += c;
            if (row.querySelector('select.je-account').value && (d > 0 || c > 0)) filled++;
        });
        debit = Math.round(debit * 100) / 100;
        credit = Math.round(credit * 100) / 100;
        document.getElementById('totalDebit').textContent = money(debit);
        document.getElementById('totalCredit').textContent = money(credit);

        var badge = document.getElementById('balanceBadge');
        var balanced = debit > 0 && debit === credit;
        if (balanced) {
            badge.className = 'je-balance ok me-auto';
            badge.innerHTML = '<i class="bi bi-check-circle"></i> Balanced';
        } else if (!debit && !credit) {
            badge.className = 'je-balance idle me-auto';
            badge.innerHTML = '<i class="bi bi-dash-circle"></i> Enter the amounts';
        } else {
            badge.className = 'je-balance bad me-auto';
            badge.innerHTML = '<i class="bi bi-exclamation-circle"></i> Out of balance by ' + money(Math.abs(debit - credit));
        }

        var ready = balanced && filled >= 2;
        document.getElementById('postEntry').disabled = !ready;
        document.getElementById('saveHint').textContent = ready ? '' : 'Needs two lines with an account, and equal debits and credits.';
        var count = rows.querySelectorAll('.je-line').length;
        rows.querySelectorAll('.je-remove').forEach(function (btn) { btn.disabled = count <= 2; });
    }

    rows.addEventListener('input', function (e) {
        // A line is either a debit or a credit.
        var row = e.target.closest('.je-line');
        if (e.target.classList.contains('je-debit') && e.target.value) row.querySelector('.je-credit').value = '';
        if (e.target.classList.contains('je-credit') && e.target.value) row.querySelector('.je-debit').value = '';
        refresh();
    });
    rows.addEventListener('change', refresh);

    rows.addEventListener('click', function (e) {
        var button = e.target.closest('.je-remove');
        if (!button || rows.querySelectorAll('.je-line').length <= 2) return;
        var select = button.closest('.je-line').querySelector('select.je-account');
        if (select.tomselect) select.tomselect.destroy();
        button.closest('.je-line').remove();
        refresh();
    });

    document.getElementById('addLine').addEventListener('click', function () {
        var html = template.innerHTML.replace(/__i__/g, String(next++));
        rows.insertAdjacentHTML('beforeend', html);
        refresh();
    });

    refresh();
})();
</script>
@endpush
