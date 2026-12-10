@extends('main')

@section('title', $account->exists ? 'Edit Account' : 'New Account')

@section('content')
@include('pages.accounting.chart_of_accounts._styles')
@php
    $editing = $account->exists;
    $isParent = (string) old('is_parent', $account->is_parent ? '1' : '0') === '1';
    $selectedCategory = old('account_category_id', $account->account_category_id ?: $categories->first()?->id);
    // A system account keeps its code and category; an account with children
    // keeps its category and stays a parent; one with postings stays a child.
    $lockCode = $editing && $account->is_system;
    $lockCategory = $editing && ($account->is_system || $hasChildren || $hasPostings);
    $lockLevel = $editing && ($hasChildren || $hasPostings);
@endphp
<div class="coa">
    <div class="coa-hero py-4">
        <div class="d-flex flex-wrap align-items-center gap-3">
            <div class="flex-grow-1">
                <div class="eyebrow"><i class="bi bi-journal-bookmark me-1"></i> Chart of Accounts</div>
                <h2>{{ $editing ? 'Edit ' . $account->code . ' · ' . $account->name : 'New Account' }}</h2>
                <p>{{ $editing ? 'Change how this account is classified and used.' : 'Add a parent account to group others, or a child account to post transactions to.' }}</p>
            </div>
            <a href="{{ route('accounting.accounts.index') }}" class="btn btn-hero-ghost"><i class="bi bi-arrow-left me-1"></i> Back to chart</a>
        </div>
    </div>

    @if($errors->any())
        <div class="alert alert-danger rounded-3">
            <div class="fw-semibold mb-1"><i class="bi bi-exclamation-triangle me-1"></i> Please fix the following:</div>
            <ul class="mb-0">@foreach($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul>
        </div>
    @endif

    <form method="POST" action="{{ $editing ? route('accounting.accounts.update', $account) : route('accounting.accounts.store') }}" id="accountForm">
        @csrf
        @if($editing) @method('PUT') @endif

        <div class="row g-4">
            <div class="col-xl-8">
                {{-- Classification --}}
                <div class="coa-section">
                    <div class="coa-section-head">
                        <div class="icon" style="background:rgba(37,99,235,.1);color:#2563eb"><i class="bi bi-diagram-3"></i></div>
                        <div>
                            <h6>Classification</h6>
                            <p>The category it belongs to, and whether it groups accounts or receives postings</p>
                        </div>
                    </div>
                    <div class="coa-section-body">
                        <div class="mb-3">
                            <label for="accountCategory" class="form-label">Category</label>
                            <select name="account_category_id" id="accountCategory" class="form-select @error('account_category_id') is-invalid @enderror" required
                                    @if($lockCategory) style="pointer-events:none" tabindex="-1" @endif>
                                @foreach($categories as $category)
                                    <option value="{{ $category->id }}" @selected((string) $selectedCategory === (string) $category->id)>{{ $category->code }} · {{ $category->name }}</option>
                                @endforeach
                            </select>
                            @if($lockCategory)
                                <div class="form-text"><i class="bi bi-lock"></i>
                                    {{ $account->is_system ? 'A system account keeps its category.' : ($hasChildren ? 'Move or delete its child accounts to change the category.' : 'Transactions are posted to it, so its category is fixed.') }}
                                </div>
                            @endif
                        </div>

                        <label class="form-label">Account level</label>
                        <div class="row g-3 mb-3">
                            <div class="col-md-6">
                                <label class="coa-choice {{ $isParent ? 'checked' : '' }} {{ $lockLevel ? 'locked' : '' }}">
                                    <input type="radio" name="is_parent" value="1" @checked($isParent) @disabled($lockLevel && !$isParent)>
                                    <div class="title"><i class="bi bi-folder2-open text-primary"></i> Parent account</div>
                                    <div class="hint">A heading that groups accounts and shows their total. It can sit under another parent. Nothing is posted to it.</div>
                                </label>
                            </div>
                            <div class="col-md-6">
                                <label class="coa-choice {{ !$isParent ? 'checked' : '' }} {{ $lockLevel ? 'locked' : '' }}">
                                    <input type="radio" name="is_parent" value="0" @checked(!$isParent) @disabled($lockLevel && $isParent)>
                                    <div class="title"><i class="bi bi-journal-text text-success"></i> Child account</div>
                                    <div class="hint">Sits under a parent account; transactions are posted to it.</div>
                                </label>
                            </div>
                        </div>
                        @if($lockLevel)<div class="form-text mb-3"><i class="bi bi-lock"></i> {{ $hasChildren ? 'It has child accounts, so it stays a parent account.' : 'Transactions are posted to it, so it stays a child account.' }}</div>@endif

                        <div id="parentRow">
                            <label for="accountParent" class="form-label">Under</label>
                            <select name="parent_id" id="accountParent" class="form-select @error('parent_id') is-invalid @enderror">
                                <option value="" id="parentNone">— Select parent account —</option>
                                @foreach($parentOptions as $row)
                                    <option value="{{ $row->account->id }}" data-category="{{ $row->account->account_category_id }}"
                                            @selected((string) old('parent_id', $account->parent_id) === (string) $row->account->id)>{{ str_repeat("\u{00A0}\u{00A0}\u{00A0}\u{00A0}", $row->depth) }}{{ $row->depth ? '└ ' : '' }}{{ $row->account->code }} · {{ $row->account->name }}</option>
                                @endforeach
                            </select>
                            <div class="form-text" id="parentHint"></div>
                            <div class="form-text text-danger" id="noParentHint" hidden><i class="bi bi-exclamation-circle"></i> This category has no parent account yet: create a parent account first.</div>
                        </div>
                    </div>
                </div>

                {{-- Account details --}}
                <div class="coa-section">
                    <div class="coa-section-head">
                        <div class="icon" style="background:rgba(5,150,105,.1);color:#059669"><i class="bi bi-card-text"></i></div>
                        <div>
                            <h6>Account details</h6>
                            <p>Code, name, type, status and a short description</p>
                        </div>
                    </div>
                    <div class="coa-section-body">
                        <div class="row g-3">
                            <div class="col-md-4">
                                <label for="accountCode" class="form-label">Code</label>
                                <input type="text" name="code" id="accountCode" class="form-control fw-semibold @error('code') is-invalid @enderror" maxlength="20"
                                       value="{{ old('code', $account->code) }}" @readonly($lockCode) required>
                                <div class="form-text" id="codeHint">@if($lockCode)<i class="bi bi-lock"></i> A system account keeps its code.@endif</div>
                            </div>
                            <div class="col-md-8">
                                <label for="accountName" class="form-label">Name</label>
                                <input type="text" name="name" id="accountName" class="form-control @error('name') is-invalid @enderror" maxlength="255"
                                       value="{{ old('name', $account->name) }}" placeholder="e.g. NMB Bank Account" required>
                            </div>
                            <div class="col-md-6">
                                <label for="accountType" class="form-label">Type <span class="text-muted fw-normal">(optional)</span></label>
                                <input type="text" name="account_type" id="accountType" class="form-control" maxlength="50" list="accountTypeList"
                                       value="{{ old('account_type', $account->account_type) }}" placeholder="Pick from the list or type">
                                <datalist id="accountTypeList"></datalist>
                            </div>
                            <div class="col-md-6">
                                <label for="accountStatus" class="form-label">Status</label>
                                <select name="status" id="accountStatus" class="form-select">
                                    <option value="active" @selected(old('status', $account->status) === 'active')>Active</option>
                                    <option value="inactive" @selected(old('status', $account->status) === 'inactive')>Inactive</option>
                                </select>
                            </div>
                            <div class="col-12">
                                <label for="accountDescription" class="form-label">Description <span class="text-muted fw-normal">(optional)</span></label>
                                <textarea name="description" id="accountDescription" class="form-control" rows="3" maxlength="1000"
                                          placeholder="What is recorded in this account?">{{ old('description', $account->description) }}</textarea>
                            </div>
                        </div>
                    </div>
                </div>

                {{-- Posting --}}
                <div class="coa-section">
                    <div class="coa-section-head">
                        <div class="icon" style="background:rgba(217,119,6,.12);color:#d97706"><i class="bi bi-sliders"></i></div>
                        <div>
                            <h6>Posting settings</h6>
                            <p>Whether the system owns this account, and whether people may post to it by hand</p>
                        </div>
                    </div>
                    <div class="coa-section-body">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <input type="hidden" name="is_system" value="0">
                                <div class="form-check form-switch">
                                    <input class="form-check-input" type="checkbox" role="switch" name="is_system" value="1" id="accountSystem"
                                           @checked((bool) old('is_system', $account->is_system)) @disabled($editing && $account->is_system)>
                                    <label class="form-check-label fw-semibold" for="accountSystem">System account</label>
                                </div>
                                @if($editing && $account->is_system)<input type="hidden" name="is_system" value="1">@endif
                                <div class="form-text">Sales, purchases or expenses post to it automatically. Its code is locked and it cannot be deleted.</div>
                            </div>
                            <div class="col-md-6">
                                <input type="hidden" name="allow_manual_posting" value="0">
                                <div class="form-check form-switch">
                                    <input class="form-check-input" type="checkbox" role="switch" name="allow_manual_posting" value="1" id="accountManual"
                                           @checked((bool) old('allow_manual_posting', $account->allow_manual_posting))>
                                    <label class="form-check-label fw-semibold" for="accountManual">Allow manual posting</label>
                                </div>
                                <div class="form-text" id="manualHint">People may post journal entries to it by hand.</div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="coa-form-actions">
                    <a href="{{ route('accounting.accounts.index') }}" class="btn btn-light border">Cancel</a>
                    <button type="submit" class="btn btn-coa"><i class="bi bi-check-circle me-1"></i> {{ $editing ? 'Save changes' : 'Save account' }}</button>
                </div>
            </div>

            {{-- Live preview --}}
            <div class="col-xl-4">
                <div class="coa-preview" id="coaPreview">
                    <div class="coa-preview-card">
                        <div class="coa-preview-top">
                            <div class="code" id="pvCode">—</div>
                            <div class="name" id="pvName">Account name</div>
                            <div class="mt-2 d-flex flex-wrap gap-2">
                                <span class="badge rounded-pill bg-white bg-opacity-25" id="pvLevel">Child account</span>
                                <span class="badge rounded-pill bg-white bg-opacity-25" id="pvStatus">Active</span>
                                <span class="badge rounded-pill bg-white bg-opacity-25 d-none" id="pvSystem"><i class="bi bi-cpu"></i> System</span>
                            </div>
                        </div>
                        <div class="coa-path">
                            <div class="small text-muted fw-semibold text-uppercase mb-1" style="letter-spacing:.06em">Where it sits</div>
                            <div id="pvPath"></div>
                        </div>
                        <div class="coa-facts">
                            <div><div class="k">Normal balance</div><div class="v" id="pvBalance">—</div></div>
                            <div><div class="k">Type</div><div class="v" id="pvType">—</div></div>
                            <div><div class="k">Posting</div><div class="v" id="pvPosting">—</div></div>
                            <div><div class="k">Status</div><div class="v" id="pvStatusFact">—</div></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</div>
@endsection

@push('scripts')
<script>
(function () {
    const accounts = @json($accountsData);
    const categories = @json($categoriesData);
    const editingId = {{ $editing ? (int) $account->id : 'null' }};

    const $ = id => document.getElementById(id);
    const category = $('accountCategory'), parent = $('accountParent'), code = $('accountCode'), name = $('accountName');
    const type = $('accountType'), status = $('accountStatus'), manual = $('accountManual'), system = $('accountSystem');
    const levelInputs = Array.from(document.querySelectorAll('input[name="is_parent"]'));
    const codeLocked = code.readOnly;
    // A new account's empty code is filled with the suggestion until the user types their own.
    let codeTouched = code.value !== '';

    const isParentLevel = () => (levelInputs.find(i => i.checked) || {}).value === '1';
    const numeric = v => /^\d+$/.test(String(v)) ? parseInt(v, 10) : null;
    const others = () => accounts.filter(a => a.id !== editingId);
    const currentCategory = () => categories.find(c => String(c.id) === category.value);

    /*
     * Next free code under whatever it sits under (the category, or a parent
     * account). The step follows the trailing zeros of that code:
     *   1000 → 1100, 1200…   1100 → 1110, 1120…   1110 → 1111, 1112…
     * and a code with no room left gets a suffix: 1112 → 1112-01, 1112-02…
     */
    function suggestCode() {
        const p = accounts.find(a => String(a.id) === parent.value);
        const cat = currentCategory();
        const baseCode = p ? p.code : (cat ? cat.code : null);
        if (!baseCode) return null;

        const siblings = others().filter(a => p ? String(a.parent) === parent.value
                                                : (!a.parent && String(a.category) === category.value));
        const taken = others().map(a => String(a.code));
        const base = numeric(baseCode);
        const zeros = base === null ? 0 : (String(baseCode).match(/0*$/)[0] || '').length;

        let next;
        if (base !== null && zeros > 0) {
            const step = Math.pow(10, zeros - 1);
            const used = siblings.map(a => numeric(a.code)).filter(n => n !== null && n > base && n < base + step * 10);
            next = String(used.length ? Math.max(...used) + step : base + step);
            while (taken.includes(next)) next = String(parseInt(next, 10) + step);
        } else {
            const prefix = baseCode + '-';
            const used = siblings.map(a => String(a.code)).filter(c => c.startsWith(prefix)).map(c => numeric(c.slice(prefix.length))).filter(n => n !== null);
            let n = used.length ? Math.max(...used) + 1 : 1;
            next = prefix + String(n).padStart(2, '0');
            while (taken.includes(next)) next = prefix + String(++n).padStart(2, '0');
        }
        return next;
    }

    function refresh() {
        const parentLevel = isParentLevel();
        levelInputs.forEach(i => i.closest('.coa-choice').classList.toggle('checked', i.checked));
        // A child account must sit under a parent; a parent account may sit
        // directly under the category or under another parent.
        parent.required = !parentLevel;
        $('parentNone').textContent = parentLevel ? '— Top level (directly under the category) —' : '— Select parent account —';
        $('parentHint').textContent = parentLevel
            ? 'Leave at top level for a main group (e.g. 1100 Current Assets), or pick a parent to nest it (e.g. 1110 under 1100).'
            : 'The parent account this one is totalled under.';

        // Only parents of the chosen category.
        let available = 0;
        Array.from(parent.options).forEach(o => {
            if (!o.value) return;
            const visible = o.dataset.category === category.value;
            o.hidden = !visible;
            if (visible) available++;
        });
        if (parent.selectedOptions[0] && parent.selectedOptions[0].hidden) parent.value = '';
        $('noParentHint').hidden = parentLevel || available > 0;

        // Parent accounts only total their children.
        if (parentLevel) manual.checked = false;
        manual.disabled = parentLevel;
        $('manualHint').textContent = parentLevel
            ? 'Parent accounts only total their child accounts: nothing is posted to them.'
            : 'People may post journal entries to it by hand.';

        const cat = currentCategory();
        $('accountTypeList').innerHTML = (cat ? cat.types : []).map(t => '<option value="' + t.replace(/"/g, '&quot;') + '"></option>').join('');

        if (!codeLocked) {
            const suggestion = suggestCode();
            if (!codeTouched && suggestion) code.value = suggestion;
            $('codeHint').textContent = suggestion && code.value !== suggestion ? 'Next free code: ' + suggestion : '';
        }

        preview();
    }

    function preview() {
        const cat = currentCategory();
        const parentLevel = isParentLevel();
        const p = accounts.find(a => String(a.id) === parent.value);
        const box = $('coaPreview');
        if (cat) {
            box.style.setProperty('--pv-color', cat.theme.color);
            box.style.setProperty('--pv-soft', cat.theme.soft);
        }
        $('pvCode').textContent = code.value || '—';
        $('pvName').textContent = name.value || 'Account name';
        $('pvLevel').textContent = parentLevel ? 'Parent account' : 'Child account';
        $('pvStatus').textContent = status.value === 'active' ? 'Active' : 'Inactive';
        $('pvSystem').classList.toggle('d-none', !(system && system.checked));

        // Category → every parent above it → this account.
        const chain = [];
        for (let up = p, guard = 0; up && guard < 20; up = accounts.find(a => a.id === up.parent), guard++) chain.unshift(up);
        const esc = s => String(s).replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
        const step = (icon, text, current) =>
            '<div class="coa-path-step' + (current ? ' current' : '') + '"><span class="ico"><i class="bi ' + icon + '"></i></span>' +
            (current ? '<strong>' + text + '</strong>' : '<span>' + text + '</span>') + '</div>';
        const line = '<div class="coa-path-line"></div>';
        let html = step('bi-collection', cat ? esc(cat.code + ' · ' + cat.name) : '—');
        chain.forEach(a => { html += line + step('bi-folder2-open', esc(a.code + ' · ' + a.name)); });
        if (!parentLevel && !p) html += line + step('bi-folder2', '<span class="text-muted">Choose a parent account</span>');
        html += line + step(parentLevel ? 'bi-folder2-open' : 'bi-journal-text', esc((code.value ? code.value + ' · ' : '') + (name.value || 'This account')), true);
        $('pvPath').innerHTML = html;

        $('pvBalance').textContent = cat ? cat.balance.charAt(0).toUpperCase() + cat.balance.slice(1) : '—';
        $('pvType').textContent = type.value || '—';
        $('pvPosting').textContent = parentLevel ? 'Totals only' : (manual.checked ? 'Manual & system' : 'System only');
        $('pvStatusFact').textContent = status.value === 'active' ? 'Active' : 'Inactive';
    }

    code.addEventListener('input', () => { codeTouched = code.value !== ''; refresh(); });
    [name, type, status, manual, system].forEach(el => el && el.addEventListener('input', preview));
    [name, type, status, manual, system].forEach(el => el && el.addEventListener('change', preview));
    [category, parent, ...levelInputs].forEach(el => el.addEventListener('change', () => {
        if (!editingId) codeTouched = false;
        refresh();
    }));

    refresh();
})();
</script>
@endpush
