@extends('main')

@section('title', 'Chart of Accounts')

@section('content')
@include('pages.accounting.chart_of_accounts._styles')
@php
    $searchText = fn ($account) => mb_strtolower(trim($account->code . ' ' . $account->name . ' ' . $account->account_type . ' ' . $account->description));
    $openTab = request('tab') === 'categories' ? 'categories' : 'accounts';
    $plural = fn ($n, $word) => $n . ' ' . \Illuminate\Support\Str::plural($word, $n);
@endphp
<div class="coa">

    {{-- ================= Header ================= --}}
    <div class="coa-hero">
        <div class="d-flex flex-wrap align-items-center gap-3">
            <div class="flex-grow-1">
                <div class="eyebrow"><i class="bi bi-journal-bookmark me-1"></i> Accounting</div>
                <h2>Chart of Accounts</h2>
                <p>Every account the business records money in, grouped by category. Parent accounts group and total; transactions are posted to child accounts.</p>
            </div>
            @if($canManage)
                <div class="d-flex flex-wrap gap-2">
                    <a href="{{ route('accounting.categories.create') }}" class="btn btn-hero-ghost"><i class="bi bi-folder-plus me-1"></i> New Category</a>
                    <a href="{{ route('accounting.accounts.create') }}" class="btn btn-hero"><i class="bi bi-plus-lg me-1"></i> New Account</a>
                </div>
            @endif
        </div>
    </div>

    {{-- ================= Stats ================= --}}
    <div class="row g-3 mb-4">
        @foreach([
            ['Categories', $stats['categories'], 'bi-collection', '#831619', 'rgba(131,22,25,.09)'],
            ['Parent accounts', $stats['parents'], 'bi-diagram-3', '#2563eb', 'rgba(37,99,235,.10)'],
            ['Child accounts', $stats['children'], 'bi-journal-text', '#059669', 'rgba(5,150,105,.10)'],
            ['System accounts', $stats['system'], 'bi-cpu', '#7c3aed', 'rgba(124,58,237,.10)'],
            ['Inactive', $stats['inactive'], 'bi-pause-circle', '#64748b', 'rgba(100,116,139,.12)'],
        ] as [$label, $value, $icon, $color, $soft])
            <div class="col-6 col-md-4 col-xl">
                <div class="coa-stat">
                    <div class="icon" style="background:{{ $soft }};color:{{ $color }}"><i class="bi {{ $icon }}"></i></div>
                    <div>
                        <div class="label">{{ $label }}</div>
                        <div class="value">{{ number_format($value) }}</div>
                    </div>
                </div>
            </div>
        @endforeach
    </div>

    {{-- ================= Tabs ================= --}}
    <ul class="nav coa-tabs mb-3" role="tablist">
        <li class="nav-item" role="presentation">
            <button type="button" class="nav-link {{ $openTab === 'accounts' ? 'active' : '' }}" data-bs-toggle="tab" data-bs-target="#coaAccounts" role="tab">
                <i class="bi bi-diagram-3 me-1"></i> Accounts <span class="badge-count">{{ $stats['parents'] + $stats['children'] }}</span>
            </button>
        </li>
        <li class="nav-item" role="presentation">
            <button type="button" class="nav-link {{ $openTab === 'categories' ? 'active' : '' }}" data-bs-toggle="tab" data-bs-target="#coaCategories" role="tab">
                <i class="bi bi-collection me-1"></i> Categories <span class="badge-count">{{ $stats['categories'] }}</span>
            </button>
        </li>
    </ul>

    <div class="tab-content">
        {{-- ================= Accounts tab ================= --}}
        <div class="tab-pane fade {{ $openTab === 'accounts' ? 'show active' : '' }}" id="coaAccounts" role="tabpanel">

            <div class="coa-toolbar mb-3">
                <div class="row g-2 align-items-center">
                    <div class="col-lg-5">
                        <div class="coa-search">
                            <i class="bi bi-search"></i>
                            <input type="search" class="form-control" id="coaSearch" placeholder="Search by code, name or type…" autocomplete="off" aria-label="Search accounts">
                            <kbd class="d-none d-md-inline">/</kbd>
                        </div>
                    </div>
                    <div class="col-lg-7 d-flex flex-wrap gap-2 justify-content-lg-end align-items-center">
                        <div class="coa-seg" role="group" aria-label="Show">
                            <button type="button" class="active" data-coa-filter="all">All</button>
                            <button type="button" data-coa-filter="active">Active</button>
                            <button type="button" data-coa-filter="inactive">Inactive</button>
                            <button type="button" data-coa-filter="system">System</button>
                        </div>
                        <button type="button" class="coa-btn-soft" id="coaExpand"><i class="bi bi-arrows-expand me-1"></i> Expand</button>
                        <button type="button" class="coa-btn-soft" id="coaCollapse"><i class="bi bi-arrows-collapse me-1"></i> Collapse</button>
                    </div>
                </div>
            </div>

            <div class="d-flex flex-wrap align-items-center justify-content-between gap-2 mb-3">
                <div class="coa-chips">
                    @foreach($tree as $node)
                        <a href="#cat-{{ $node->category->id }}" class="coa-chip" style="--chip-color:{{ $node->theme['color'] }};--chip-soft:{{ $node->theme['soft'] }}">
                            <span class="dot"></span>{{ $node->category->name }}
                            <span class="count">{{ $node->category->accounts->count() }}</span>
                        </a>
                    @endforeach
                </div>
                <div class="small text-muted" id="coaResultInfo" aria-live="polite"></div>
            </div>

            @forelse($tree as $node)
                @php
                    $category = $node->category;
                    $theme = $node->theme;
                    $parentCount = $category->accounts->where('is_parent', true)->count();
                    $childCount = $category->accounts->where('is_parent', false)->count();
                @endphp
                <div class="coa-category" id="cat-{{ $category->id }}" data-category
                     style="--cat-color:{{ $theme['color'] }};--cat-soft:{{ $theme['soft'] }}">
                    <div class="coa-category-head" data-category-toggle>
                        <div class="cat-icon"><i class="bi {{ $theme['icon'] }}"></i></div>
                        <div class="flex-grow-1" style="min-width:0">
                            <div class="d-flex flex-wrap align-items-center gap-2">
                                <span class="cat-code">{{ $category->code }}</span>
                                <span class="cat-name">{{ $category->name }}</span>
                                <span class="coa-pill {{ $category->normal_balance }}"><i class="bi bi-arrow-left-right"></i> {{ ucfirst($category->normal_balance) }} balance</span>
                                @if($category->status === 'inactive')<span class="coa-pill">Inactive</span>@endif
                            </div>
                            <div class="cat-meta mt-1 text-truncate">
                                {{ $plural($parentCount, 'parent') }} · {{ $plural($childCount, 'child account') }}
                                @if($category->description) — {{ $category->description }} @endif
                            </div>
                        </div>
                        @if($canManage)
                            <a href="{{ route('accounting.accounts.create', ['category' => $category->id, 'level' => 'parent']) }}" class="coa-add-btn d-none d-sm-inline-flex"><i class="bi bi-plus-lg me-1"></i> Parent account</a>
                        @endif
                        <i class="bi bi-chevron-down coa-chevron ms-1"></i>
                    </div>

                    <div class="coa-category-body">
                        @if(empty($node->rows))
                            <div class="coa-empty">
                                <i class="bi bi-inbox"></i>
                                No accounts yet. Start with a parent account, e.g. “{{ substr($category->code, 0, 1) }}100 {{ $category->typeSuggestions()[0] ?? 'Main' }}”.
                            </div>
                        @else
                            <div class="table-responsive">
                                <table class="table coa-table">
                                    <thead>
                                        <tr>
                                            <th style="width:150px" class="ps-4">Code</th>
                                            <th>Account</th>
                                            <th class="d-none d-md-table-cell">Type</th>
                                            <th class="d-none d-lg-table-cell">Posting</th>
                                            <th>Status</th>
                                            @if($canManage)<th style="width:150px"></th>@endif
                                        </tr>
                                    </thead>
                                    <tbody>
                                        @foreach($node->rows as $row)
                                            @php $a = $row->account; @endphp
                                            <tr class="{{ $a->is_parent ? 'coa-parent' : 'coa-child' }} coa-depth-{{ min($row->depth, 6) }}"
                                                data-id="{{ $a->id }}" data-ancestors="{{ implode(' ', $row->ancestors) }}"
                                                @if($a->is_parent) data-toggle-row @endif
                                                data-search="{{ $searchText($a) }}" data-status="{{ $a->status }}" data-system="{{ $a->is_system ? 1 : 0 }}">
                                                <td class="ps-4 text-nowrap">
                                                    <span class="coa-indent" style="--depth:{{ $row->depth }}"></span>
                                                    @if($a->is_parent)<i class="bi bi-chevron-down coa-chevron me-1"></i>@endif
                                                    <span class="coa-code" data-hl>{{ $a->code }}</span>
                                                </td>
                                                <td>
                                                    <span class="coa-indent" style="--depth:{{ $row->depth }}"></span>
                                                    @if($row->depth > 0)<span class="coa-branch"></span>@endif
                                                    @if($a->is_parent)<i class="bi bi-folder2-open me-1 coa-folder"></i>@endif
                                                    <span class="{{ $a->is_parent ? 'fw-bold' : '' }}" data-hl>{{ $a->name }}</span>
                                                    @if($a->is_system)<span class="coa-tag system ms-1" title="Sales, purchases or expenses will post here automatically"><i class="bi bi-cpu"></i> System</span>@endif
                                                    @if($a->is_parent)<span class="small text-muted ms-1">· {{ $plural($row->childCount, 'account') }}</span>@endif
                                                    @if($a->description)<div class="coa-desc" style="--depth:{{ $row->depth }}">{{ $a->description }}</div>@endif
                                                </td>
                                                <td class="d-none d-md-table-cell text-muted" data-hl>{{ $a->account_type ?: '—' }}</td>
                                                <td class="d-none d-lg-table-cell">
                                                    @if($a->is_parent)
                                                        <span class="small text-muted"><i class="bi bi-sigma me-1"></i>Totals only</span>
                                                    @elseif($a->allow_manual_posting)
                                                        <span class="small"><i class="bi bi-pencil-square me-1 text-success"></i>Manual &amp; system</span>
                                                    @else
                                                        <span class="small text-muted"><i class="bi bi-lock me-1"></i>System only</span>
                                                    @endif
                                                </td>
                                                <td><span class="coa-status {{ $a->isActive() ? 'on' : '' }}"><span class="dot"></span>{{ $a->isActive() ? 'Active' : 'Inactive' }}</span></td>
                                                @if($canManage)
                                                    <td class="coa-actions pe-3">
                                                        @if($a->is_parent)
                                                            <a href="{{ route('accounting.accounts.create', ['category' => $category->id, 'level' => 'child', 'parent' => $a->id]) }}" class="coa-add-btn me-1" title="Add an account under {{ $a->name }}"><i class="bi bi-plus-lg"></i> Add</a>
                                                        @endif
                                                        @if($canLedger)
                                                            <a href="{{ route('accounting.ledger.index', ['account' => $a->id]) }}" class="coa-icon-btn" title="Ledger of {{ $a->name }}" aria-label="Ledger of {{ $a->name }}"><i class="bi bi-book"></i></a>
                                                        @endif
                                                        <a href="{{ route('accounting.accounts.edit', $a) }}" class="coa-icon-btn" title="Edit {{ $a->name }}" aria-label="Edit {{ $a->name }}"><i class="bi bi-pencil"></i></a>
                                                        @unless($a->is_system)
                                                            <form method="POST" action="{{ route('accounting.accounts.destroy', $a) }}" class="d-inline" data-confirm="Delete account {{ $a->code }} {{ $a->name }}?">
                                                                @csrf @method('DELETE')
                                                                <button class="coa-icon-btn danger" title="Delete" aria-label="Delete {{ $a->name }}"><i class="bi bi-trash"></i></button>
                                                            </form>
                                                        @endunless
                                                    </td>
                                                @endif
                                            </tr>
                                        @endforeach
                                    </tbody>
                                </table>
                            </div>
                        @endif
                    </div>
                </div>
            @empty
                <div class="coa-empty border rounded-4"><i class="bi bi-inbox"></i>No categories yet.</div>
            @endforelse
            <div class="coa-empty border rounded-4 coa-hidden" id="coaNoResults"><i class="bi bi-search"></i>No accounts match your search.</div>

            <div class="small text-muted mt-2">
                <i class="bi bi-info-circle me-1"></i>
                Accounts tagged <span class="coa-tag system"><i class="bi bi-cpu"></i> System</span> are the ones sales, purchases and expenses will post to automatically: they keep their code and cannot be deleted, only made inactive.
            </div>
        </div>

        {{-- ================= Categories tab ================= --}}
        <div class="tab-pane fade {{ $openTab === 'categories' ? 'show active' : '' }}" id="coaCategories" role="tabpanel">
            <div class="row g-3">
                @foreach($categories as $category)
                    @php $theme = $category->theme(); @endphp
                    <div class="col-md-6 col-xl-4">
                        <div class="coa-category h-100 mb-0" style="--cat-color:{{ $theme['color'] }};--cat-soft:{{ $theme['soft'] }}">
                            <div class="p-3 p-xl-4 d-flex flex-column h-100">
                                <div class="d-flex align-items-start gap-3 mb-3">
                                    <div class="cat-icon"><i class="bi {{ $theme['icon'] }}"></i></div>
                                    <div class="flex-grow-1" style="min-width:0">
                                        <div class="d-flex flex-wrap align-items-center gap-2">
                                            <span class="cat-code">{{ $category->code }}</span>
                                            @if($category->is_default)<span class="coa-tag default">Default</span>@endif
                                            @if($category->status === 'inactive')<span class="coa-pill">Inactive</span>@endif
                                        </div>
                                        <div class="cat-name mt-1">{{ $category->name }}</div>
                                    </div>
                                    @if($canManage)
                                        <div class="text-nowrap">
                                            <a href="{{ route('accounting.categories.edit', $category) }}" class="coa-icon-btn" aria-label="Edit {{ $category->name }}"><i class="bi bi-pencil"></i></a>
                                            @unless($category->is_default)
                                                <form method="POST" action="{{ route('accounting.categories.destroy', $category) }}" class="d-inline" data-confirm="Delete category {{ $category->name }}?">
                                                    @csrf @method('DELETE')
                                                    <button class="coa-icon-btn danger" aria-label="Delete {{ $category->name }}"><i class="bi bi-trash"></i></button>
                                                </form>
                                            @endunless
                                        </div>
                                    @endif
                                </div>
                                <p class="cat-meta flex-grow-1 mb-3">{{ $category->description ?: 'No description.' }}</p>
                                <div class="d-flex flex-wrap gap-2 align-items-center">
                                    <span class="coa-pill {{ $category->normal_balance }}"><i class="bi bi-arrow-left-right"></i> {{ ucfirst($category->normal_balance) }} balance</span>
                                    <span class="coa-pill"><i class="bi bi-journal-text"></i> {{ $plural($category->accounts->count(), 'account') }}</span>
                                </div>
                            </div>
                        </div>
                    </div>
                @endforeach
            </div>
            <div class="small text-muted mt-3">
                <i class="bi bi-info-circle me-1"></i>
                The five default categories cannot be deleted or renamed. Assets and expenses normally carry a debit balance; liabilities, equity and income a credit balance.
            </div>
        </div>
    </div>
</div>
@endsection

@push('scripts')
<script>
(function () {
    const search = document.getElementById('coaSearch');
    const info = document.getElementById('coaResultInfo');
    const categories = Array.from(document.querySelectorAll('[data-category]'));
    const collapsed = new Set();   // ids of parent rows the user closed
    let filter = 'all';

    const rowsOf = category => Array.from(category.querySelectorAll('tbody tr[data-id]'));
    const ancestorsOf = row => (row.dataset.ancestors || '').split(' ').filter(Boolean);

    function matches(row, q) {
        if (filter === 'active' && row.dataset.status !== 'active') return false;
        if (filter === 'inactive' && row.dataset.status !== 'inactive') return false;
        if (filter === 'system' && row.dataset.system !== '1') return false;
        return !q || (row.dataset.search || '').includes(q);
    }

    function escapeHtml(s) { return s.replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c])); }
    function highlight(row, q) {
        row.querySelectorAll('[data-hl]').forEach(function (el) {
            if (el.dataset.text === undefined) el.dataset.text = el.textContent;
            const text = el.dataset.text;
            const i = q ? text.toLowerCase().indexOf(q) : -1;
            el.innerHTML = i < 0 ? escapeHtml(text)
                : escapeHtml(text.slice(0, i)) + '<mark class="coa-hit">' + escapeHtml(text.slice(i, i + q.length)) + '</mark>' + escapeHtml(text.slice(i + q.length));
        });
    }

    // Decide which rows show: everything (minus closed branches) when not
    // searching; otherwise the matches, the accounts above them, and, for a
    // matching parent with no status filter, everything under it.
    function apply() {
        const q = search.value.trim().toLowerCase();
        const filtering = q !== '' || filter !== 'all';
        let total = 0;

        categories.forEach(function (category) {
            const rows = rowsOf(category);
            const visible = new Set();
            let hits = 0;

            if (!filtering) {
                rows.forEach(r => visible.add(r.dataset.id));
            } else {
                const hitIds = new Set(rows.filter(r => matches(r, q)).map(r => r.dataset.id));
                hits = hitIds.size;
                rows.forEach(function (r) {
                    const ancestors = ancestorsOf(r);
                    const underHitParent = filter === 'all' && ancestors.some(id => hitIds.has(id));
                    if (hitIds.has(r.dataset.id) || underHitParent) {
                        visible.add(r.dataset.id);
                        ancestors.forEach(id => visible.add(id));
                    }
                });
            }

            rows.forEach(function (r) {
                const closed = !filtering && ancestorsOf(r).some(id => collapsed.has(id));
                r.style.display = visible.has(r.dataset.id) && !closed ? '' : 'none';
                r.classList.toggle('is-collapsed', !filtering && collapsed.has(r.dataset.id));
                highlight(r, q);
            });

            total += hits;
            category.classList.toggle('coa-hidden', filtering && visible.size === 0);
            if (filtering && visible.size > 0) category.classList.remove('is-collapsed');
        });

        info.textContent = filtering ? total + ' matching ' + (total === 1 ? 'account' : 'accounts') : '';
        document.getElementById('coaNoResults').classList.toggle('coa-hidden', !filtering || total > 0);
    }

    // ---------- expand / collapse ----------
    document.querySelectorAll('[data-toggle-row]').forEach(function (row) {
        row.addEventListener('click', function (e) {
            if (e.target.closest('a, button, form')) return;
            const id = row.dataset.id;
            collapsed.has(id) ? collapsed.delete(id) : collapsed.add(id);
            apply();
        });
    });
    document.querySelectorAll('[data-category-toggle]').forEach(function (head) {
        head.addEventListener('click', function (e) {
            if (e.target.closest('a, button, form')) return;
            head.closest('[data-category]').classList.toggle('is-collapsed');
        });
    });
    document.getElementById('coaExpand').addEventListener('click', function () {
        collapsed.clear();
        categories.forEach(c => c.classList.remove('is-collapsed'));
        apply();
    });
    document.getElementById('coaCollapse').addEventListener('click', function () {
        // Close the top-level parents: each category shows its main groups only.
        document.querySelectorAll('[data-toggle-row]').forEach(r => { if (!r.dataset.ancestors) collapsed.add(r.dataset.id); });
        apply();
    });

    // ---------- search + status filter ----------
    search.addEventListener('input', apply);
    document.querySelectorAll('[data-coa-filter]').forEach(function (button) {
        button.addEventListener('click', function () {
            document.querySelectorAll('[data-coa-filter]').forEach(b => b.classList.toggle('active', b === button));
            filter = button.dataset.coaFilter;
            apply();
        });
    });

    // "/" jumps to the search box.
    document.addEventListener('keydown', function (e) {
        if (e.key === '/' && !e.target.closest('input, textarea, select, [contenteditable]')) {
            e.preventDefault();
            search.focus();
        }
    });
})();
</script>
@endpush
