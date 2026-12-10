@extends('main')

@section('title', 'Account Mapping')

@section('content')
@include('pages.accounting.chart_of_accounts._styles')
@php
    $percent = $progress['total'] ? (int) floor($progress['mapped'] * 100 / $progress['total']) : 0;
    $missingTotal = $progress['total'] - $progress['mapped'];

    // <option>s for one purpose, the chosen account selected. Groups are "Category › Parent".
    $optionsHtml = function (string $purpose, $selected) use ($options) {
        $html = '';
        foreach ($options[$purpose] ?? [] as $group => $accounts) {
            $html .= '<optgroup label="' . e($group) . '">';
            foreach ($accounts as $a) {
                $html .= '<option value="' . $a['id'] . '"' . ((int) $selected === $a['id'] ? ' selected' : '') . '>'
                    . e($a['code'] . ' · ' . $a['name']) . ($a['inactive'] ? ' (inactive)' : '') . '</option>';
            }
            $html .= '</optgroup>';
        }
        return $html;
    };
    $columnLabel = fn ($purpose) => $purpose === 'account' ? 'Account' : $purposes[$purpose]['label'];
    $overridden = $overrides->pluck('id')->all();
@endphp
<div class="coa map">

    {{-- ================= Header ================= --}}
    <div class="coa-hero">
        <div class="d-flex flex-wrap align-items-center gap-3">
            <div class="flex-grow-1">
                <div class="eyebrow"><i class="bi bi-diagram-3 me-1"></i> Accounting</div>
                <h2>Account Mapping</h2>
                <p>Choose the account each payment method, sale, expense and credit is recorded in. The automatic postings follow this map; anything left empty lands in Suspense until it is mapped.</p>
            </div>
            <div class="d-flex flex-wrap gap-2">
                <a href="{{ route('accounting.accounts.index') }}" class="btn btn-hero-ghost"><i class="bi bi-journal-bookmark me-1"></i> Chart of Accounts</a>
                <form method="POST" action="{{ route('accounting.mapping.suggested') }}" class="d-inline"
                      data-confirm="Fill every empty box with the suggested account? Boxes you have already mapped are not changed.">
                    @csrf
                    <input type="hidden" name="tab" value="{{ $activeTab }}" class="js-tab-field">
                    <button type="submit" class="btn btn-hero"><i class="bi bi-magic me-1"></i> Apply suggested mapping</button>
                </form>
            </div>
        </div>
    </div>

    {{-- ================= Progress ================= --}}
    <div class="map-progress mb-4">
        <div class="flex-grow-1">
            <div class="d-flex flex-wrap align-items-baseline gap-2">
                <h6 class="mb-0">{{ $progress['mapped'] }} of {{ $progress['total'] }} boxes mapped</h6>
                @if($missingTotal)
                    <span class="map-badge warn"><i class="bi bi-exclamation-circle"></i> {{ $missingTotal }} still empty</span>
                @else
                    <span class="map-badge ok"><i class="bi bi-check2-circle"></i> Everything is mapped</span>
                @endif
            </div>        </div>
    </div>

    @if($errors->any())
        <div class="alert alert-danger d-flex gap-2 align-items-start" role="alert">
            <i class="bi bi-exclamation-octagon mt-1"></i>
            <div>@foreach($errors->all() as $error)<div>{{ $error }}</div>@endforeach</div>
        </div>
    @endif

    {{-- ================= Tabs ================= --}}
    <ul class="nav coa-tabs mb-3 flex-nowrap overflow-auto" role="tablist">
        @foreach($sections as $key => $section)
            <li class="nav-item" role="presentation">
                <button type="button" class="nav-link text-nowrap {{ $activeTab === $key ? 'active' : '' }}" data-bs-toggle="tab"
                        data-bs-target="#map-{{ $key }}" data-tab="{{ $key }}" role="tab">
                    <i class="bi {{ $section['icon'] }} me-1"></i> {{ $section['title'] }}
                    @if($section['missing'])
                        <span class="badge-count map-missing" title="{{ $section['missing'] }} empty">{{ $section['missing'] }}</span>
                    @else
                        <i class="bi bi-check-circle-fill map-done ms-1" title="All mapped"></i>
                    @endif
                </button>
            </li>
        @endforeach
    </ul>

    <form method="POST" action="{{ route('accounting.mapping.update') }}" id="mapForm">
        @csrf
        @method('PUT')
        <input type="hidden" name="tab" value="{{ $activeTab }}" class="js-tab-field">

        <div class="tab-content">
            @foreach($sections as $key => $section)
                @php $wide = count($section['columns']) > 1; @endphp
                <div class="tab-pane fade {{ $activeTab === $key ? 'show active' : '' }}" id="map-{{ $key }}" role="tabpanel">
                    <div class="coa-section">
                        <div class="coa-section-head">
                            <div class="icon" style="background:rgba(131,22,25,.09);color:#831619"><i class="bi {{ $section['icon'] }}"></i></div>
                            <div>
                                <h6>{{ $section['title'] }}</h6>
                                <p>{{ $section['description'] }}</p>
                            </div>
                        </div>
                        <div class="table-responsive">
                            <table class="table coa-table map-table align-middle">
                                <thead>
                                    <tr>
                                        <th style="width:{{ $wide ? '26%' : '40%' }}">Item</th>
                                        @foreach($section['columns'] as $column)
                                            <th>{{ $columnLabel($column) }}</th>
                                        @endforeach
                                        <th class="text-end" style="width:110px">Status</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    @forelse($section['items'] as $item)
                                        <tr class="map-row">
                                            <td>
                                                <div class="d-flex align-items-center gap-3">
                                                    <span class="map-item-icon"><i class="bi {{ $item['icon'] ?? 'bi-dot' }}"></i></span>
                                                    <div class="min-w-0">
                                                        <div class="fw-semibold">{{ $item['name'] }}</div>
                                                        <div class="map-note">{{ $item['note'] }}</div>
                                                    </div>
                                                </div>
                                            </td>
                                            @foreach($item['purposes'] as $purpose)
                                                @php $current = $mappings->get(\App\Services\Accounting\AccountMappingService::key($item['type'], $item['id'], $purpose)); @endphp
                                                <td>
                                                    <select name="mappings[{{ $item['type'] }}][{{ $item['id'] }}][{{ $purpose }}]"
                                                            class="form-select map-select" data-initial="{{ $current }}"
                                                            aria-label="{{ $item['name'] }}: {{ $purposes[$purpose]['label'] }}">
                                                        <option value="">— Not mapped —</option>
                                                        {!! $optionsHtml($purpose, $current) !!}
                                                    </select>
                                                </td>
                                            @endforeach
                                            <td class="text-end"><span class="map-state"></span></td>
                                        </tr>
                                    @empty
                                        <tr><td colspan="{{ count($section['columns']) + 2 }}">
                                            <div class="coa-empty"><i class="bi bi-inbox"></i>Nothing to map here yet.</div>
                                        </td></tr>
                                    @endforelse
                                </tbody>
                            </table>
                        </div>
                    </div>

                    @if($key === 'sales')
                        {{-- Product categories with accounts of their own --}}
                        <div class="coa-section">
                            <div class="coa-section-head flex-wrap">
                                <div class="icon" style="background:rgba(37,99,235,.10);color:#2563eb"><i class="bi bi-tags"></i></div>
                                <div class="flex-grow-1">
                                    <h6>Product category accounts <span class="coa-tag default ms-1">Optional</span></h6>
                                    <p>Give a product category its own income, cost or stock account. A box left empty follows the retail or wholesale default above.</p>
                                </div>
                                <div class="d-flex gap-2 align-items-center map-add">
                                    <select id="mapAddCategory" class="form-select" aria-label="Product category to add">
                                        <option value="">Choose a product category…</option>
                                        @foreach($productCategories as $pc)
                                            <option value="{{ $pc->id }}" @disabled(in_array($pc->id, $overridden))>{{ $pc->name }}</option>
                                        @endforeach
                                    </select>
                                    <button type="button" class="coa-btn-soft text-nowrap" id="mapAddBtn"><i class="bi bi-plus-lg me-1"></i> Add</button>
                                </div>
                            </div>
                            <div class="table-responsive">
                                <table class="table coa-table map-table align-middle">
                                    <thead>
                                        <tr>
                                            <th style="width:26%">Product category</th>
                                            @foreach(['income', 'cost', 'inventory'] as $purpose)
                                                <th>{{ $purposes[$purpose]['label'] }}</th>
                                            @endforeach
                                            <th class="text-end" style="width:110px"></th>
                                        </tr>
                                    </thead>
                                    <tbody id="mapOverrides">
                                        @foreach($overrides as $pc)
                                            <tr class="map-row map-override" data-category="{{ $pc->id }}">
                                                <td>
                                                    <div class="d-flex align-items-center gap-3">
                                                        <span class="map-item-icon"><i class="bi bi-tag"></i></span>
                                                        <div class="fw-semibold">{{ $pc->name }}</div>
                                                    </div>
                                                </td>
                                                @foreach(['income', 'cost', 'inventory'] as $purpose)
                                                    @php $current = $mappings->get(\App\Services\Accounting\AccountMappingService::key('product_category', $pc->id, $purpose)); @endphp
                                                    <td>
                                                        <select name="mappings[product_category][{{ $pc->id }}][{{ $purpose }}]" class="form-select map-select"
                                                                data-initial="{{ $current }}" data-optional="1" aria-label="{{ $pc->name }}: {{ $purposes[$purpose]['label'] }}">
                                                            <option value="">Follows sale default</option>
                                                            {!! $optionsHtml($purpose, $current) !!}
                                                        </select>
                                                    </td>
                                                @endforeach
                                                <td class="text-end">
                                                    <button type="button" class="coa-icon-btn danger js-remove-override" title="Remove: use the sale defaults again" aria-label="Remove {{ $pc->name }}">
                                                        <i class="bi bi-x-lg"></i>
                                                    </button>
                                                </td>
                                            </tr>
                                        @endforeach
                                        <tr class="map-overrides-empty {{ $overrides->isEmpty() ? '' : 'coa-hidden' }}">
                                            <td colspan="5">
                                                <div class="coa-empty"><i class="bi bi-tags"></i>No category has its own accounts. Every product follows the retail or wholesale default.</div>
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>

                        <template id="mapOverrideTemplate">
                            <tr class="map-row map-override is-new" data-category="__ID__">
                                <td>
                                    <div class="d-flex align-items-center gap-3">
                                        <span class="map-item-icon"><i class="bi bi-tag"></i></span>
                                        <div><div class="fw-semibold js-name"></div><div class="map-note">New: saved when you click Save</div></div>
                                    </div>
                                </td>
                                @foreach(['income', 'cost', 'inventory'] as $purpose)
                                    <td>
                                        <select name="mappings[product_category][__ID__][{{ $purpose }}]" class="form-select map-select" data-initial="" data-optional="1">
                                            <option value="">Follows sale default</option>
                                            {!! $optionsHtml($purpose, null) !!}
                                        </select>
                                    </td>
                                @endforeach
                                <td class="text-end">
                                    <button type="button" class="coa-icon-btn danger js-remove-override" title="Remove"><i class="bi bi-x-lg"></i></button>
                                </td>
                            </tr>
                        </template>
                    @endif
                </div>
            @endforeach
        </div>

        <div id="mapRemoved"></div>

        {{-- ================= Save bar ================= --}}
        <div class="map-savebar" id="mapSavebar">
            <div class="d-flex align-items-center gap-2">
                <span class="map-pulse"></span>
                <span><strong id="mapDirtyCount">0</strong> unsaved <span id="mapDirtyWord">changes</span></span>
            </div>
            <div class="d-flex gap-2">
                <button type="button" class="coa-btn-soft" id="mapDiscard">Discard</button>
                <button type="submit" class="btn btn-coa"><i class="bi bi-check2 me-1"></i> Save mapping</button>
            </div>
        </div>
    </form>
</div>
@endsection

@push('styles')
<style>
.map-progress { display: flex; align-items: center; gap: 22px; background: var(--coa-card); border: 1px solid var(--coa-border); border-radius: var(--coa-radius); padding: 18px 22px; }
.map-progress h6 { font-weight: 700; font-size: 16px; }
.map-ring { --size: 74px; width: var(--size); height: var(--size); border-radius: 50%; flex-shrink: 0; display: grid; place-items: center;
    background: conic-gradient(var(--coa-brand) calc(var(--p) * 1%), var(--bs-secondary-bg) 0); position: relative; }
.map-ring::before { content: ''; position: absolute; inset: 8px; border-radius: 50%; background: var(--coa-card); }
.map-ring span { position: relative; font-weight: 800; font-size: 19px; }
.map-ring small { font-size: 11px; font-weight: 700; color: var(--coa-muted); }
.map-bar { height: 8px; border-radius: 999px; background: var(--bs-secondary-bg); overflow: hidden; }
.map-bar span { display: block; height: 100%; border-radius: 999px; background: linear-gradient(90deg, var(--coa-brand), #c2410c); transition: width .4s; }
.map-legend { display: flex; flex-wrap: wrap; gap: 16px; font-size: 12.5px; }
.map-legend .dot, .map-state .dot { display: inline-block; width: 8px; height: 8px; border-radius: 50%; margin-right: 5px; vertical-align: 1px; }
.dot.ok { background: #16a34a; box-shadow: 0 0 0 3px rgba(22, 163, 74, .15); }
.dot.warn { background: #f59e0b; box-shadow: 0 0 0 3px rgba(245, 158, 11, .18); }
.dot.follow { background: #94a3b8; }
.map-badge { display: inline-flex; align-items: center; gap: 5px; font-size: 12px; font-weight: 700; padding: 3px 10px; border-radius: 999px; }
.map-badge.warn { background: rgba(245, 158, 11, .14); color: #b45309; }
.map-badge.ok { background: rgba(22, 163, 74, .12); color: #15803d; }
.coa-tabs .badge-count.map-missing { background: rgba(245, 158, 11, .16); color: #b45309; }
.map-done { color: #16a34a; font-size: 13px; }
.map-table td { padding-top: 12px; padding-bottom: 12px; }
.map-table .form-select { border-radius: 10px; min-width: 210px; }
.map-item-icon { width: 36px; height: 36px; border-radius: 10px; display: inline-flex; align-items: center; justify-content: center; background: var(--bs-secondary-bg); color: var(--coa-muted); font-size: 16px; flex-shrink: 0; }
.map-row.is-empty .map-item-icon { background: rgba(245, 158, 11, .14); color: #b45309; }
.map-row.is-mapped .map-item-icon { background: rgba(131, 22, 25, .08); color: var(--coa-brand); }
.map-row.is-changed td:first-child { box-shadow: inset 3px 0 0 var(--coa-brand); }
.map-row.is-new { background: rgba(37, 99, 235, .04); }
.map-note { font-size: 12.5px; color: var(--coa-muted); }
.map-state { font-size: 12.5px; font-weight: 600; white-space: nowrap; }
.map-add .form-select, .map-add .ts-wrapper { min-width: 240px; }
.min-w-0 { min-width: 0; }
.map-savebar { position: sticky; bottom: 16px; z-index: 20; display: flex; align-items: center; justify-content: space-between; gap: 12px; flex-wrap: wrap;
    margin: 6px 0 30px; padding: 12px 16px 12px 20px; border-radius: 14px; background: var(--coa-card); border: 1px solid var(--coa-border);
    box-shadow: 0 12px 32px rgba(15, 23, 42, .12); transform: translateY(12px); opacity: 0; pointer-events: none; transition: all .2s; }
.map-savebar.show { transform: none; opacity: 1; pointer-events: auto; }
.map-pulse { width: 9px; height: 9px; border-radius: 50%; background: var(--coa-brand); box-shadow: 0 0 0 4px rgba(131, 22, 25, .18); }
</style>
@endpush

@push('scripts')
<script>
(function () {
    const form = document.getElementById('mapForm');
    const savebar = document.getElementById('mapSavebar');
    const removed = document.getElementById('mapRemoved');
    const overrides = document.getElementById('mapOverrides');
    const emptyRow = overrides ? overrides.querySelector('.map-overrides-empty') : null;
    const addSelect = document.getElementById('mapAddCategory');
    // Categories that already had their own accounts when the page opened.
    const savedOverrides = new Set(Array.from(document.querySelectorAll('.map-override')).map(r => r.dataset.category));
    let saving = false;

    // Remember the open tab, so saving comes back to it.
    document.querySelectorAll('[data-bs-toggle="tab"][data-tab]').forEach(function (btn) {
        btn.addEventListener('shown.bs.tab', function () {
            document.querySelectorAll('.js-tab-field').forEach(f => f.value = btn.dataset.tab);
            const url = new URL(location.href);
            url.searchParams.set('tab', btn.dataset.tab);
            history.replaceState(null, '', url);
        });
    });

    // Row colour and status text from its boxes.
    function paintRow(row) {
        const selects = row.querySelectorAll('select.map-select');
        const optional = selects.length && selects[0].dataset.optional === '1';
        const filled = Array.from(selects).filter(s => s.value).length;
        const changed = row.classList.contains('is-new') || Array.from(selects).some(s => s.value !== (s.dataset.initial || ''));
        row.classList.toggle('is-changed', changed);
        row.classList.toggle('is-mapped', filled === selects.length);
        row.classList.toggle('is-empty', !optional && filled < selects.length);
        const state = row.querySelector('.map-state');
        if (state) {
            state.innerHTML = filled === selects.length
                ? '<i class="dot ok"></i>Mapped'
                : (filled ? '<i class="dot warn"></i>' + (selects.length - filled) + ' empty' : '<i class="dot warn"></i>Empty');
        }
    }

    function dirtyCount() {
        let n = removed.querySelectorAll('[data-removed]').length;
        form.querySelectorAll('select.map-select').forEach(function (s) {
            if (s.value !== (s.dataset.initial || '')) n++;
        });
        n += form.querySelectorAll('.map-override.is-new').length;
        return n;
    }

    function refresh() {
        form.querySelectorAll('.map-row').forEach(paintRow);
        const n = dirtyCount();
        document.getElementById('mapDirtyCount').textContent = n;
        document.getElementById('mapDirtyWord').textContent = n === 1 ? 'change' : 'changes';
        savebar.classList.toggle('show', n > 0);
        if (emptyRow) emptyRow.classList.toggle('coa-hidden', !!overrides.querySelector('.map-override'));
    }

    form.addEventListener('change', function (e) {
        if (e.target.matches('select.map-select')) refresh();
    });

    // Add a product category with its own accounts.
    document.getElementById('mapAddBtn')?.addEventListener('click', function () {
        const id = addSelect.value;
        if (!id) { addSelect.tomselect ? addSelect.tomselect.focus() : addSelect.focus(); return; }
        const name = addSelect.options[addSelect.selectedIndex].text;
        const html = document.getElementById('mapOverrideTemplate').innerHTML.replaceAll('__ID__', id);
        const holder = document.createElement('tbody');
        holder.innerHTML = html.trim();
        const row = holder.firstElementChild;
        row.querySelector('.js-name').textContent = name;
        // Re-adding one removed in this visit: drop its "clear" fields.
        removed.querySelectorAll('[data-for="' + id + '"]').forEach(el => el.remove());
        overrides.insertBefore(row, emptyRow);
        setOption(id, true);
        refresh();
    });

    // Remove one: its boxes are cleared on save, so the sale defaults apply again.
    overrides?.addEventListener('click', function (e) {
        const btn = e.target.closest('.js-remove-override');
        if (!btn) return;
        const row = btn.closest('.map-override');
        const id = row.dataset.category;
        if (savedOverrides.has(id)) {
            ['income', 'cost', 'inventory'].forEach(function (purpose) {
                const input = document.createElement('input');
                input.type = 'hidden';
                input.name = 'mappings[product_category][' + id + '][' + purpose + ']';
                input.value = '';
                input.dataset.for = id;
                if (purpose === 'income') input.dataset.removed = id; // counted once
                removed.appendChild(input);
            });
        }
        row.remove();
        setOption(id, false);
        refresh();
    });

    // Keep the "add" list from offering a category already listed.
    function setOption(id, used) {
        const opt = addSelect.querySelector('option[value="' + id + '"]');
        if (opt) opt.disabled = used;
        addSelect.value = '';
        if (addSelect.tomselect) {
            addSelect.tomselect.clear(true);
            addSelect.tomselect.sync();
        }
    }

    document.getElementById('mapDiscard').addEventListener('click', function () {
        saving = true;
        location.reload();
    });

    form.addEventListener('submit', function () { saving = true; });
    window.addEventListener('beforeunload', function (e) {
        if (!saving && dirtyCount() > 0) { e.preventDefault(); e.returnValue = ''; }
    });

    refresh();
})();
</script>
@endpush
