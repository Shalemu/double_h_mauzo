@php
    // Menus come from the account, not the page: a staff account gets the
    // staff (POS) menu, and anyone whose role has admin-panel permissions
    // (staff included) also gets the admin menu, each link filtered by permission.
    $authUser = Auth::user();
    $staffUser = ($authUser && $authUser->isStaff()) ? $authUser : null;
    $adminUser = ($authUser && (!$staffUser || $authUser->isAdminTier())) ? $authUser : null;
    $activeShop = $adminUser
        ? (session('active_shop_id') ? \App\Models\Shops::find(session('active_shop_id')) : null)
        : null;
    $pendingOrders = ($adminUser && $adminUser->isAdminTier())
        ? \App\Models\Order::where('status', 'pending')
            ->when($activeShop, fn ($q) => $q->where('shop_id', $activeShop->id))
            ->count()
        : 0;
    $openIssues = ($adminUser && $adminUser->isAdminTier())
        ? \App\Models\Feedback::where(fn ($q) => $q->whereNull('status')->orWhere('status', '!=', 'resolved'))
            ->when($activeShop, fn ($q) => $q->where('shop_id', $activeShop->id))
            ->count()
        : 0;
    // Purchase orders waiting to be received (Purchases › Receive Orders).
    $pendingPurchases = ($adminUser && $adminUser->hasPermission('purchases.receive'))
        ? \App\Models\PurchaseInvoice::pending()
            ->when($activeShop, fn ($q) => $q->where('shop_id', $activeShop->id))
            ->count()
        : 0;
    $can =fn ($permission) => $staffUser && $staffUser->hasPermission($permission);
@endphp

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;500;600;700&display=swap" rel="stylesheet">

<style>
/* A little wider than AdminLTE's 250px so labels like "Product Management"
   fit on one line. AdminLTE uses this variable for the page offset too. */
:root, [data-bs-theme=light] { --lte-sidebar-width: 270px; }

/* Dark slate sidebar: bold Outfit labels, roomy rows, soft highlight with a logo-red
   icon on the current page. The logo stays pinned; the menu scrolls
   and its scrollbar only shows while the mouse is over the sidebar. */
.premium-sidebar {
    --sidebar-bg:#1e293b;
    --sidebar-active:#334155;
    --sidebar-hover:rgba(255,255,255,.06);
    /* Logo red (#831619), lifted so it stays readable on the dark sidebar */
    --sidebar-accent:#ec4e53;
    font-family:'Outfit', system-ui, -apple-system, 'Segoe UI', sans-serif;
    background:var(--sidebar-bg) !important; border-right:none; display:flex !important; flex-direction:column;
    height:100vh; max-height:100vh; overflow-y:auto !important; overflow-x:hidden;
}
/* Firefox only: Chrome ignores the ::-webkit-scrollbar rules below (and
   shows arrow buttons) whenever scrollbar-color is set. */
@supports (-moz-appearance:none) {
    .premium-sidebar { scrollbar-width:thin; scrollbar-color:transparent transparent; }
    .premium-sidebar:hover { scrollbar-color:rgba(255,255,255,.3) transparent; }
}
.premium-sidebar::-webkit-scrollbar { width:6px; }
.premium-sidebar::-webkit-scrollbar-track { background:transparent; }
.premium-sidebar::-webkit-scrollbar-thumb { background-color:transparent; border-radius:6px; }
.premium-sidebar:hover::-webkit-scrollbar-thumb { background-color:rgba(255,255,255,.3); }
.premium-sidebar::-webkit-scrollbar-thumb:hover { background-color:rgba(255,255,255,.5); }
.premium-sidebar::-webkit-scrollbar-button { display:none; height:0; }

/* Brand */
.premium-sidebar .sidebar-brand { position:sticky; top:0; z-index:2; background:var(--sidebar-bg); flex-shrink:0; height:auto !important; overflow:visible !important;
    padding:22px 16px 18px; display:flex; flex-direction:column; align-items:center; gap:10px; border-bottom:1px solid rgba(255,255,255,.08); }
.premium-sidebar .brand-image-wrap { width:64px; height:64px; border-radius:14px; background:#fff; display:flex; align-items:center; justify-content:center; padding:8px; box-shadow:0 4px 14px rgba(0,0,0,.25); }
.premium-sidebar .brand-image { width:100%; height:100%; object-fit:contain; }
.premium-sidebar .brand-text { color:#fff !important; font-weight:700; font-size:17px; letter-spacing:.01em; text-align:center; }
.premium-sidebar .fy-chip { display:inline-flex; align-items:center; gap:6px; font-size:12px; font-weight:600; color:#cbd5e1;
    background:rgba(255,255,255,.08); border-radius:999px; padding:3px 10px; }
.premium-sidebar .fy-chip-warn { color:#fde68a; background:rgba(245,158,11,.18); }

/* Menu */
.premium-sidebar .sidebar-wrapper { flex:0 0 auto; height:auto !important; overflow:visible !important; padding:14px 14px 24px !important; }
.premium-sidebar .nav-item { margin-bottom:6px !important; }
.premium-sidebar .nav-link {
    display:flex; align-items:center; gap:14px;
    padding:13px 16px !important; border-radius:10px;
    color:#fff !important; font-size:16px; font-weight:600; letter-spacing:.005em;
    transition:background .15s, color .15s;
}
.premium-sidebar .nav-link:hover { background:var(--sidebar-hover); }
.premium-sidebar .nav-link.active { background:var(--sidebar-active) !important; }
.premium-sidebar .nav-link[aria-expanded="true"] { background:var(--sidebar-hover) !important; }
.premium-sidebar .nav-icon { font-size:20px; width:24px; margin:0 !important; text-align:center; color:#fff; flex-shrink:0; }
/* Every label on one line (e.g. "Product Management", "Manage Business"); a
   label too long for the sidebar ends in "…" instead of wrapping. */
.premium-sidebar .nav-link { gap:12px; }
.premium-sidebar .nav-link > span:not(.nav-badge) { flex:1 1 auto; min-width:0; white-space:nowrap; overflow:hidden; text-overflow:ellipsis; }
.premium-sidebar .nav-badge { flex-shrink:0; }
.premium-sidebar .nav-link.active .nav-icon,
.premium-sidebar .nav-link[aria-expanded="true"] .nav-icon { color:var(--sidebar-accent); }
.premium-sidebar .nav-link .bi-chevron-down { font-size:14px; margin-left:auto; transition:transform .2s; }
.premium-sidebar .nav-link[aria-expanded="true"] .bi-chevron-down { transform:rotate(180deg); }

/* Sub-menu */
.premium-sidebar .nav-submenu { list-style:none; padding:4px 0 6px; margin:0; }
.premium-sidebar .nav-submenu .nav-link { padding:10px 16px 10px 54px !important; font-size:15px; font-weight:500; color:#cbd5e1 !important; }
.premium-sidebar .nav-submenu .nav-link:hover { color:#fff !important; }
.premium-sidebar .nav-submenu .nav-link.active { background:var(--sidebar-active) !important; color:#fff !important; }

/* Category headings + dividers */
.premium-sidebar .nav-section-title { font-size:11.5px; font-weight:600; text-transform:uppercase; letter-spacing:.1em; color:#94a3b8; padding:14px 16px 8px; list-style:none; }
.premium-sidebar .nav-divider { height:1px; background:rgba(255,255,255,.08); margin:12px 6px 4px; list-style:none; }

.premium-sidebar .nav-badge { margin-left:auto; background:var(--sidebar-accent); color:#fff; font-size:11.5px; font-weight:700; border-radius:10px; padding:1px 8px; }
</style>

<aside class="app-sidebar premium-sidebar shadow" data-bs-theme="dark">
    <div class="sidebar-brand">
        <div class="brand-image-wrap">
            <img src="{{ \App\Models\Setting::logoUrl() }}" alt="Logo" class="brand-image">
        </div>
        <span class="brand-text">{{ \App\Models\Setting::businessName() }}</span>
        @php $currentFy = \App\Models\FinancialYear::current(); @endphp
        @if($currentFy)
            <span class="fy-chip {{ $currentFy->contains(now()) ? '' : 'fy-chip-warn' }}"
                  title="{{ $currentFy->contains(now()) ? 'Current financial year: ' . $currentFy->period() : 'Today is outside the current financial year (' . $currentFy->period() . ')' }}">
                <i class="bi bi-calendar-range"></i> {{ $currentFy->name }}
            </span>
        @endif
    </div>


    <div class="sidebar-wrapper">
        <nav class="mt-2">
            @php
                // Menu definition lives in config/sidebar.php.
                $user = $authUser;
                $badges = ['pending_orders' => $pendingOrders, 'open_issues' => $openIssues, 'pending_purchases' => $pendingPurchases];

                $isDistributor = $staffUser && \App\Models\Distribution::where('staff_id', $staffUser->id)->exists();
                $onTrip = $isDistributor && \App\Models\Distribution::openFor($staffUser->id);
                $allowed = function (array $item, string $menu) use ($can, $authUser, $adminUser, $isDistributor, $onTrip) {
                    if (!empty($item['super_user']) && !($authUser && $authUser->super_user)) return false;
                    if (!empty($item['distributor']) && !$isDistributor) return false;
                    if (!empty($item['hide_on_trip']) && $onTrip) return false;
                    if ($menu === 'staff') {
                        $permission = $item['permission'] ?? null;
                        return $permission === null || collect((array) $permission)->contains($can);
                    }
                    // Admin links default to the same map the server enforces.
                    $permission = array_key_exists('permission', $item)
                        ? $item['permission']
                        : \App\Http\Middleware\PanelPermissionMiddleware::permissionFor($item['route']);
                    return $permission === null
                        || collect((array) $permission)->contains(fn ($p) => $adminUser->hasPermission($p));
                };
                $isActive = fn (array $item) => request()->routeIs(...(array) ($item['patterns'] ?? $item['route']));
                $params = fn (array $item) => collect($item['params'] ?? [])->map(fn ($attr) => $user->{$attr})->all();

                // Drop links the user may not open, and groups left with no children.
                $menuSections = function (string $menu) use ($allowed) {
                    $keep = fn ($item) => $allowed($item, $menu);
                    return collect(config('sidebar.' . $menu, []))
                        ->map(function ($section) use ($keep) {
                            $section['items'] = collect($section['items'] ?? [])->map(function ($item) use ($keep) {
                                if (isset($item['children'])) {
                                    $item['children'] = array_values(array_filter($item['children'], $keep));
                                    return $item['children'] ? $item : null;
                                }
                                return $keep($item) ? $item : null;
                            })->filter()->values();
                            return $section;
                        })
                        ->filter(fn ($section) => $section['items']->isNotEmpty())
                        ->values();
                };

                $staffSections = $staffUser ? $menuSections('staff') : collect();
                $adminSections = $adminUser ? $menuSections('admin') : collect();

                // Staff with admin-panel permissions get one menu: the admin
                // menu, with their staff links merged into the matching sections
                // and a single POS (the admin POS when the role has it, else the
                // staff POS in its place).
                if ($staffSections->isNotEmpty() && $adminSections->isNotEmpty()) {
                    $posRoutes = ['staff.dashboard', 'admin.pos.index'];
                    $isPos = fn ($item) => in_array($item['route'] ?? null, $posRoutes, true);
                    $staffItems = $staffSections->flatMap(fn ($section) => $section['items']->map(fn ($item) => $item + ['section' => $section['title'] ?? null]));
                    $hasAdminPos = $adminSections->contains(fn ($section) => $section['items']->contains($isPos));
                    $staffPos = $staffItems->first($isPos);
                    $sectionFor = ['Sales' => 'Sales', 'Stock' => 'Inventory', 'Other' => 'Administration'];

                    foreach ($staffItems->reject($isPos) as $item) {
                        $title = $item['merge_into'] ?? $sectionFor[$item['section']] ?? 'Administration';
                        $index = $adminSections->search(fn ($section) => ($section['title'] ?? null) === $title);
                        if ($index === false) {
                            $adminSections->push(['title' => $title, 'items' => collect()]);
                            $index = $adminSections->count() - 1;
                        }
                        $section = $adminSections[$index];
                        $section['items'] = $section['items']->push($item);
                        $adminSections[$index] = $section;
                    }

                    if (!$hasAdminPos && $staffPos) {
                        $index = $adminSections->search(fn ($section) => ($section['title'] ?? null) === 'Sales');
                        if ($index === false) {
                            $adminSections->prepend(['title' => 'Sales', 'items' => collect([$staffPos])]);
                        } else {
                            $section = $adminSections[$index];
                            $section['items'] = $section['items']->prepend($staffPos);
                            $adminSections[$index] = $section;
                        }
                    }

                    $staffSections = collect();
                }
                $sections = $staffSections->concat($adminSections)->values();
            @endphp

            <ul class="nav flex-column" id="sidebarAccordion">
                @foreach($sections as $section)
                    @unless($loop->first)
                        <li class="nav-divider"></li>
                    @endunless
                    @if(!empty($section['title']))
                        <li class="nav-section-title">{{ $section['title'] }}</li>
                    @endif

                    @foreach($section['items'] as $item)
                        @if(isset($item['children']))
                            @php
                                $groupId = \Illuminate\Support\Str::camel($item['title']) . 'Submenu';
                                $open = collect($item['children'])->contains($isActive);
                                // Closed group: show its sub-links' counters on the group itself.
                                $groupBadge = collect($item['children'])->sum(fn ($c) => isset($c['badge']) ? (int) ($badges[$c['badge']] ?? 0) : 0);
                            @endphp
                            <li class="nav-item mb-1">
                                <a href="#{{ $groupId }}" class="nav-link d-flex align-items-center px-3 py-2 {{ $open ? 'active' : '' }}"
                                   data-bs-toggle="collapse" role="button" aria-expanded="{{ $open ? 'true' : 'false' }}">
                                    <i class="nav-icon bi {{ $item['icon'] ?? '' }}"></i><span class="flex-grow-1">{{ $item['title'] }}</span>
                                    @if($groupBadge && !$open)<span class="nav-badge me-1" aria-label="{{ $groupBadge }} waiting">{{ $groupBadge }}</span>@endif
                                    <i class="bi bi-chevron-down"></i>
                                </a>
                                <div class="collapse {{ $open ? 'show' : '' }}" id="{{ $groupId }}" data-bs-parent="#sidebarAccordion">
                                    <ul class="nav-submenu">
                                        @foreach($item['children'] as $child)
                                            <li>
                                                @php $childBadge = isset($child['badge']) ? ($badges[$child['badge']] ?: null) : null; @endphp
                                                <a href="{{ route($child['route'], $params($child)) }}" class="nav-link d-flex align-items-center py-2 {{ $isActive($child) ? 'active' : '' }}"
                                                   @if($isActive($child)) aria-current="page" @endif>
                                                    <span>{{ $child['title'] }}</span>
                                                    @if($childBadge)
                                                        <span class="nav-badge" aria-label="{{ $childBadge }} waiting">{{ $childBadge }}</span>
                                                    @endif
                                                </a>
                                            </li>
                                        @endforeach
                                    </ul>
                                </div>
                            </li>
                        @else
                            @include('components.sidebar_link', [
                                'route' => $item['route'],
                                'label' => $item['title'],
                                'icon' => $item['icon'] ?? '',
                                'isActive' => $isActive($item),
                                'params' => $params($item),
                                'badge' => isset($item['badge']) ? ($badges[$item['badge']] ?: null) : null,
                            ])
                        @endif
                    @endforeach
                @endforeach
            </ul>
        </nav>
    </div>
</aside>
