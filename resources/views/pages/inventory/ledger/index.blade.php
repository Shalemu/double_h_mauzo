@extends('main')

@section('title', $product ? 'Stock card · ' . $product->name : 'Inventory Ledger')

@section('content')
@include('pages.accounting.chart_of_accounts._styles')
@include('pages.accounting.journal._styles')
@php
    $qty = fn ($value) => rtrim(rtrim(number_format((float) $value, 3), '0'), '.');
    $signed = fn ($value) => $value < 0 ? '<span class="text-danger">' . $qty($value) . '</span>' : $qty($value);
    $from = date('d M Y', strtotime($filters['date_from']));
    $to = date('d M Y', strtotime($filters['date_to']));
    $unit = $product?->unit?->short_name ?: $product?->unit?->name;
    $query = fn (array $extra) => route('inventory.ledger.index', array_filter(array_merge([
        'product' => $filters['product'], 'shop' => $filters['shop'], 'type' => $filters['type'],
        'search' => $filters['search'], 'date_from' => $filters['date_from'], 'date_to' => $filters['date_to'],
    ], $extra), fn ($v) => $v !== null && $v !== ''));

    // Bootstrap colour name => hex, for the movement icons.
    $hex = ['primary' => '#2563eb', 'success' => '#16a34a', 'info' => '#0891b2', 'warning' => '#d97706', 'danger' => '#dc2626', 'dark' => '#475569', 'secondary' => '#64748b'];
    $typeOf = fn ($type) => $types[$type] ?? [ucwords(str_replace('_', ' ', $type)), 'bi-dot', 'secondary'];
    $movement = function ($type) use ($typeOf, $hex) {
        [$label, $icon, $color] = $typeOf($type);
        $c = $hex[$color] ?? '#64748b';
        return '<div class="inv-move"><span class="inv-move-icon" style="--c:' . $c . '"><i class="bi ' . $icon . '"></i></span><span>' . e($label) . '</span></div>';
    };
    $initials = fn ($name) => strtoupper(collect(preg_split('/\s+/', trim((string) $name)))->filter()->take(2)->map(fn ($w) => mb_substr($w, 0, 1))->implode(''));
    $lines = $product ? $card['lines'] : $movements['lines'];
@endphp
<div class="coa inv">

    {{-- ================= Header ================= --}}
    <div class="coa-hero plain mb-3">
        <div class="d-flex flex-wrap align-items-center gap-3">
            <div class="flex-grow-1">
                <div class="eyebrow"><i class="bi bi-journal-text me-1"></i> Inventory</div>
                <h2 class="mb-1">Inventory Ledger</h2>
                <p class="mb-0">Every stock movement, with what is left after each one. Choose a product to see its stock card.</p>
            </div>
            <div class="d-flex flex-wrap gap-2 d-print-none">
                @if($product)
                    <a href="{{ $query(['product' => null, 'type' => null, 'page' => null]) }}" class="btn btn-hero-ghost"><i class="bi bi-list-ul me-1"></i> All movements</a>
                @endif
                <button type="button" class="btn btn-hero" onclick="window.print()"><i class="bi bi-printer me-1"></i> Print</button>
            </div>
        </div>
    </div>

    {{-- ================= Filters ================= --}}
    <form method="GET" action="{{ route('inventory.ledger.index') }}" class="inv-card inv-filter mb-3 d-print-none" id="invForm">
        <div class="row g-3">
            <div class="col-12 col-lg-6">
                <label class="inv-label" for="invProduct"><i class="bi bi-box-seam me-1"></i>Product</label>
                <select name="product" id="invProduct" class="form-select">
                    <option value="">All products</option>
                    @foreach($productOptions as $option)
                        <option value="{{ $option->id }}" @selected($filters['product'] === $option->id)>{{ $option->name }}{{ $option->barcode ? ' · ' . $option->barcode : '' }} · {{ $option->shop?->name ?? 'No shop' }}{{ $option->trashed() ? ' (deleted)' : '' }}</option>
                    @endforeach
                </select>
            </div>
            <div class="col-6 col-lg-3">
                <label class="inv-label" for="invShop"><i class="bi bi-shop me-1"></i>Shop</label>
                <select name="shop" id="invShop" class="form-select">
                    <option value="">All shops</option>
                    @foreach($shops as $shop)
                        <option value="{{ $shop->id }}" @selected($filters['shop'] === $shop->id)>{{ $shop->label }}</option>
                    @endforeach
                </select>
            </div>
            <div class="col-6 col-lg-3">
                <label class="inv-label" for="invType"><i class="bi bi-arrow-down-up me-1"></i>Movement</label>
                <select name="type" id="invType" class="form-select">
                    <option value="">All movements</option>
                    @foreach($types as $key => [$label])
                        <option value="{{ $key }}" @selected($filters['type'] === $key)>{{ $label }}</option>
                    @endforeach
                </select>
            </div>
        </div>

        <div class="inv-filter-foot">
            <div class="inv-dates">
                <i class="bi bi-calendar3 text-muted"></i>
                <input type="date" name="date_from" id="invFrom" class="form-control form-control-sm" value="{{ $filters['date_from'] }}" aria-label="From">
                <span class="text-muted small">to</span>
                <input type="date" name="date_to" id="invTo" class="form-control form-control-sm" value="{{ $filters['date_to'] }}" aria-label="To">
            </div>
            <div class="inv-ranges">
                @foreach($ranges as $label => [$rFrom, $rTo])
                    <button type="button" class="js-range {{ $filters['date_from'] === $rFrom && $filters['date_to'] === $rTo ? 'active' : '' }}"
                            data-from="{{ $rFrom }}" data-to="{{ $rTo }}">{{ $label }}</button>
                @endforeach
            </div>
            <div class="d-flex gap-2 ms-xl-auto flex-grow-1 flex-xl-grow-0">
                @unless($product)
                    <div class="input-group input-group-sm inv-search">
                        <span class="input-group-text"><i class="bi bi-search"></i></span>
                        <input type="search" name="search" class="form-control" placeholder="Product, barcode, reference…" value="{{ $filters['search'] }}">
                    </div>
                @endunless
                <button type="submit" class="btn btn-coa btn-sm px-3 text-nowrap"><i class="bi bi-funnel me-1"></i> Apply</button>
                <a href="{{ route('inventory.ledger.index') }}" class="btn coa-btn-soft btn-sm" title="Reset" aria-label="Reset"><i class="bi bi-arrow-counterclockwise"></i></a>
            </div>
        </div>
    </form>

    @if($product)
        {{-- ================= Product banner ================= --}}
        <div class="inv-card inv-product mb-3">
            <div class="inv-avatar">{{ $initials($product->name) }}</div>
            <div class="min-w-0 flex-grow-1">
                <h5 class="mb-1 fw-bold text-truncate">{{ $product->name }}
                    @if($product->trashed())<span class="badge text-bg-danger ms-1 align-middle" style="font-size:11px">Deleted</span>@endif
                </h5>
                <div class="d-flex flex-wrap gap-2">
                    <span class="inv-tag"><i class="bi bi-shop"></i>{{ $product->shop?->label ?? 'No shop' }}</span>
                    @if($product->barcode)<span class="inv-tag"><i class="bi bi-upc"></i>{{ $product->barcode }}</span>@endif
                    @if($unit)<span class="inv-tag"><i class="bi bi-rulers"></i>{{ $unit }}</span>@endif
                    <span class="inv-tag"><i class="bi bi-calendar-range"></i>{{ $from }} – {{ $to }}</span>
                </div>
            </div>
            <div class="inv-now">
                <div class="inv-now-label">In stock now</div>
                <div class="inv-now-value">{!! $signed($product->quantity) !!}</div>
            </div>
        </div>

        {{-- ================= Flow: opening → in → out → closing ================= --}}
        <div class="inv-flow mb-3">
            <div class="inv-flow-step">
                <div class="inv-flow-label">Opening stock</div>
                <div class="inv-flow-value">{!! $signed($card['opening']) !!}</div>
                <div class="inv-flow-sub">on {{ $from }}</div>
            </div>
            <div class="inv-flow-op text-success"><i class="bi bi-plus-lg"></i></div>
            <div class="inv-flow-step in">
                <div class="inv-flow-label">Stock in</div>
                <div class="inv-flow-value">{{ $qty($card['in']) }}</div>
                <div class="inv-flow-sub">received & returned</div>
            </div>
            <div class="inv-flow-op text-danger"><i class="bi bi-dash-lg"></i></div>
            <div class="inv-flow-step out">
                <div class="inv-flow-label">Stock out</div>
                <div class="inv-flow-value">{{ $qty($card['out']) }}</div>
                <div class="inv-flow-sub">sold & sent out</div>
            </div>
            <div class="inv-flow-op"><i class="bi bi-pause-fill" style="transform:rotate(90deg)"></i></div>
            <div class="inv-flow-step closing">
                <div class="inv-flow-label">Closing stock</div>
                <div class="inv-flow-value">{!! $signed($card['closing']) !!}</div>
                <div class="inv-flow-sub">on {{ $to }}</div>
            </div>
        </div>
    @else
        {{-- ================= Summary ================= --}}
        <div class="inv-stats mb-3">
            @foreach([
                ['Movements', number_format($movements['count']), 'bi-arrow-down-up', '#64748b'],
                ['Products moved', number_format($movements['products']), 'bi-box-seam', '#0369a1'],
                ['Stock in', $qty($movements['in']), 'bi-box-arrow-in-down', '#16a34a'],
                ['Stock out', $qty($movements['out']), 'bi-box-arrow-up', '#dc2626'],
            ] as [$label, $value, $icon, $color])
                <div class="inv-stat" style="--c:{{ $color }}">
                    <span class="inv-stat-icon"><i class="bi {{ $icon }}"></i></span>
                    <div>
                        <div class="inv-stat-label">{{ $label }}</div>
                        <div class="inv-stat-value">{{ $value }}</div>
                    </div>
                </div>
            @endforeach
        </div>
    @endif

    {{-- ================= Movements ================= --}}
    <div class="inv-card p-0 overflow-hidden">
        <div class="inv-table-head">
            <div>
                <div class="fw-semibold">{{ $product ? 'Stock card' : 'All movements' }}</div>
                <div class="inv-muted">{{ $from }} – {{ $to }} · {{ number_format($lines->total()) }} {{ Str::plural('movement', $lines->total()) }}{{ $filters['type'] ? ' · ' . $typeOf($filters['type'])[0] . ' only' : '' }}</div>
            </div>
            @if($product && $card['byType']->isNotEmpty())
                <div class="d-flex flex-wrap gap-2 d-print-none">
                    @foreach($card['byType'] as $type => $row)
                        @php [$tLabel, $tIcon, $tColor] = $typeOf($type); @endphp
                        <a href="{{ $query(['type' => $filters['type'] === $type ? null : $type, 'page' => null]) }}"
                           class="inv-chip {{ $filters['type'] === $type ? 'active' : '' }}" style="--c:{{ $hex[$tColor] ?? '#64748b' }}"
                           title="{{ $filters['type'] === $type ? 'Show all movements' : 'Show only ' . $tLabel }}">
                            <i class="bi {{ $tIcon }}"></i>{{ $tLabel }} <b>{{ $row->c }}</b>
                        </a>
                    @endforeach
                </div>
            @endif
        </div>

        <div class="table-responsive">
            @php
                $cols = $product ? 6 : 7;
                $perDay = $lines->getCollection()->countBy(fn ($l) => $l->moved_at->toDateString());
                $lastDay = null;
            @endphp
            <table class="table inv-table align-middle mb-0">
                <thead>
                    <tr>
                        <th style="width:80px">Time</th>
                        @unless($product)<th>Product</th>@endunless
                        <th>Movement</th>
                        <th class="text-end" style="width:110px">Balance before</th>
                        <th class="text-end" style="width:110px">Change</th>
                        <th class="text-end" style="width:110px">Balance after</th>
                        <th style="width:180px">By</th>
                    </tr>
                </thead>
                <tbody>
                    @if($product && !$filters['type'])
                        @php
                            $first = $lines->first();
                            $carried = $lines->onFirstPage() ? $card['opening'] : ($first ? $first->balance_after - $first->quantity_in + $first->quantity_out : null);
                        @endphp
                        @if($carried !== null)
                            <tr class="inv-edge">
                                <td colspan="{{ $cols - 4 }}"><i class="bi bi-flag me-2"></i>{{ $lines->onFirstPage() ? 'Opening stock on ' . $from : 'Brought forward' }}</td>
                                <td class="text-end"><span class="inv-bal">{!! $signed($carried) !!}</span></td>
                                <td></td>
                                <td></td>
                                <td></td>
                            </tr>
                        @endif
                    @endif

                    @forelse($lines as $line)
                        @php $day = $line->moved_at->toDateString(); @endphp
                        @if($day !== $lastDay)
                            @php $lastDay = $day; @endphp
                            <tr class="inv-day">
                                <td colspan="{{ $cols }}">
                                    <span class="inv-day-date">{{ $line->moved_at->format('l, d M Y') }}</span>
                                    <span class="inv-day-count">{{ $perDay[$day] }} {{ Str::plural('movement', $perDay[$day]) }}</span>
                                </td>
                            </tr>
                        @endif
                        @php [$tLabel, $tIcon, $tColor] = $typeOf($line->type); $c = $hex[$tColor] ?? '#64748b'; $change = $line->quantity_in - $line->quantity_out; $before = $line->balance_after - $line->quantity_in + $line->quantity_out; @endphp
                        <tr>
                            <td class="inv-time">{{ $line->moved_at->format('H:i') }}</td>
                            @unless($product)
                                <td class="min-w-0" style="max-width:320px">
                                    <a href="{{ $query(['product' => $line->product_id, 'type' => null, 'search' => null, 'page' => null]) }}" class="inv-product-link" title="Open the stock card">
                                        {{ $line->product?->name ?? 'Product #' . $line->product_id }}
                                    </a>
                                    <div class="inv-muted text-truncate">
                                        @unless($filters['shop']){{ $line->shop?->label }}@endunless
                                        @if($line->product?->barcode)@unless($filters['shop']) · @endunless{{ $line->product->barcode }}@endif
                                        @if($line->product?->trashed()) · <span class="text-danger">deleted</span>@endif
                                    </div>
                                </td>
                            @endunless
                            <td class="min-w-0">
                                <div class="d-flex align-items-center gap-2">
                                    <span class="inv-move-icon" style="--c:{{ $c }}"><i class="bi {{ $tIcon }}"></i></span>
                                    <div class="min-w-0">
                                        <div class="fw-semibold lh-sm">{{ $tLabel }}</div>
                                        <div class="inv-muted text-truncate">
                                            @if($url = $line->sourceUrl())
                                                <a href="{{ $url }}" class="inv-ref">{{ $line->reference }}</a>
                                            @else
                                                {{ $line->reference }}
                                            @endif
                                            @if($line->note) · {{ $line->note }}@endif
                                        </div>
                                    </div>
                                </div>
                            </td>
                            <td class="text-end"><span class="inv-bal">{!! $signed($before) !!}</span></td>
                            <td class="text-end"><span class="inv-qty {{ $change >= 0 ? 'in' : 'out' }}">{{ $change >= 0 ? '+' : '−' }}{{ $qty(abs($change)) }}</span></td>
                            <td class="text-end"><span class="inv-bal">{!! $signed($line->balance_after) !!}</span></td>
                            <td>
                                @if($line->user)
                                    <div class="d-flex align-items-center gap-2 min-w-0">
                                        <span class="inv-user">{{ $initials($line->user->name) }}</span>
                                        <span class="small text-truncate">{{ $line->user->name }}</span>
                                    </div>
                                @else
                                    <span class="inv-muted">—</span>
                                @endif
                            </td>
                        </tr>
                    @empty
                        <tr><td colspan="{{ $cols }}">
                            <div class="inv-empty">
                                <i class="bi bi-inbox"></i>
                                <div class="fw-semibold">No stock movements here</div>
                                <small>{{ $product && !$card['hasAny'] ? 'Nothing has been recorded for this product yet.' : 'Try a wider date range, or another shop or movement type.' }}</small>
                            </div>
                        </td></tr>
                    @endforelse

                    @if($product && !$filters['type'] && $lines->onLastPage() && $lines->total())
                        <tr class="inv-edge inv-close">
                            <td colspan="{{ $cols - 3 }}"><i class="bi bi-check2-circle me-2"></i>Closing stock on {{ $to }}</td>
                            <td class="text-end text-nowrap small"><span class="text-success fw-semibold">+{{ $qty($card['in']) }}</span> / <span class="text-danger fw-semibold">−{{ $qty($card['out']) }}</span></td>
                            <td class="text-end"><span class="inv-bal strong">{!! $signed($card['closing']) !!}</span></td>
                            <td></td>
                        </tr>
                    @endif
                </tbody>
            </table>
        </div>

        @if($lines->total())
            <div class="inv-foot d-print-none">
                <div class="inv-muted">Showing <b>{{ $lines->firstItem() }}–{{ $lines->lastItem() }}</b> of <b>{{ number_format($lines->total()) }}</b></div>
                @if($lines->hasPages())
                    <div class="je-pager">{{ $lines->onEachSide(1)->links('pagination::bootstrap-5') }}</div>
                @endif
            </div>
        @endif
    </div>
</div>
@endsection

@push('styles')
<style>
.inv { --inv-soft: var(--bs-tertiary-bg); }
.inv .inv-card { background: var(--coa-card); border: 1px solid var(--coa-border); border-radius: var(--coa-radius); padding: 18px 20px; box-shadow: 0 1px 2px rgba(15, 23, 42, .04); }
.inv .inv-muted { color: var(--coa-muted); font-size: 12px; }
.inv .inv-label { display: block; font-size: 11.5px; font-weight: 600; letter-spacing: .03em; text-transform: uppercase; color: var(--coa-muted); margin-bottom: 6px; }

/* Filters */
.inv .inv-filter-foot { display: flex; flex-wrap: wrap; align-items: center; gap: 12px; margin-top: 16px; padding-top: 14px; border-top: 1px dashed var(--coa-border); }
.inv .inv-dates { display: flex; align-items: center; gap: 8px; }
.inv .inv-dates input { width: 140px; }
.inv .inv-ranges { display: inline-flex; flex-wrap: wrap; background: var(--inv-soft); border-radius: 10px; padding: 3px; gap: 2px; }
.inv .inv-ranges button { border: 0; background: transparent; padding: 4px 11px; border-radius: 8px; font-size: 12.5px; color: var(--coa-muted); cursor: pointer; transition: .15s; }
.inv .inv-ranges button:hover { color: var(--coa-brand); }
.inv .inv-ranges button.active { background: var(--coa-card); color: var(--coa-brand); font-weight: 600; box-shadow: 0 1px 3px rgba(15, 23, 42, .12); }
.inv .inv-search { min-width: 240px; }

/* Product banner */
.inv .inv-product { display: flex; align-items: center; gap: 16px; flex-wrap: wrap; }
.inv .inv-avatar { width: 54px; height: 54px; border-radius: 14px; display: grid; place-items: center; font-weight: 700; font-size: 18px; color: #fff; background: linear-gradient(135deg, var(--coa-brand), #c2410c); flex-shrink: 0; }
.inv .inv-tag { display: inline-flex; align-items: center; gap: 5px; font-size: 12px; padding: 3px 9px; border-radius: 999px; background: var(--inv-soft); color: var(--bs-body-color); }
.inv .inv-tag i { color: var(--coa-muted); }
.inv .inv-now { text-align: right; padding-left: 20px; border-left: 1px solid var(--coa-border); }
.inv .inv-now-label { font-size: 11.5px; text-transform: uppercase; letter-spacing: .04em; color: var(--coa-muted); font-weight: 600; }
.inv .inv-now-value { font-size: 30px; font-weight: 800; line-height: 1.1; color: var(--coa-brand); }

/* Flow */
.inv .inv-flow { display: flex; align-items: stretch; gap: 10px; }
.inv .inv-flow-step { flex: 1; background: var(--coa-card); border: 1px solid var(--coa-border); border-radius: var(--coa-radius); padding: 14px 16px; position: relative; overflow: hidden; }
.inv .inv-flow-step::before { content: ''; position: absolute; inset: 0 auto 0 0; width: 4px; background: #94a3b8; }
.inv .inv-flow-step.in::before { background: #16a34a; }
.inv .inv-flow-step.out::before { background: #dc2626; }
.inv .inv-flow-step.closing { background: color-mix(in srgb, var(--coa-brand) 6%, var(--coa-card)); border-color: color-mix(in srgb, var(--coa-brand) 30%, var(--coa-border)); }
.inv .inv-flow-step.closing::before { background: var(--coa-brand); }
.inv .inv-flow-label { font-size: 11.5px; text-transform: uppercase; letter-spacing: .04em; color: var(--coa-muted); font-weight: 600; }
.inv .inv-flow-value { font-size: 24px; font-weight: 800; line-height: 1.25; }
.inv .inv-flow-step.in .inv-flow-value { color: #16a34a; }
.inv .inv-flow-step.out .inv-flow-value { color: #dc2626; }
.inv .inv-flow-step.closing .inv-flow-value { color: var(--coa-brand); }
.inv .inv-flow-sub { font-size: 12px; color: var(--coa-muted); }
.inv .inv-flow-op { display: grid; place-items: center; width: 30px; flex-shrink: 0; font-size: 18px; color: var(--coa-muted); }

/* Stats */
.inv .inv-stats { display: grid; grid-template-columns: repeat(4, 1fr); gap: 12px; }
.inv .inv-stat { display: flex; align-items: center; gap: 12px; background: var(--coa-card); border: 1px solid var(--coa-border); border-radius: var(--coa-radius); padding: 14px 16px; }
.inv .inv-stat-icon { width: 42px; height: 42px; border-radius: 12px; display: grid; place-items: center; font-size: 18px; color: var(--c); background: color-mix(in srgb, var(--c) 12%, transparent); }
.inv .inv-stat-label { font-size: 12px; color: var(--coa-muted); }
.inv .inv-stat-value { font-size: 21px; font-weight: 800; line-height: 1.2; }

/* Table */
.inv .inv-table-head { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 12px; padding: 14px 20px; border-bottom: 1px solid var(--coa-border); }
.inv .inv-chip { display: inline-flex; align-items: center; gap: 6px; padding: 4px 11px; border-radius: 999px; font-size: 12.5px; text-decoration: none; color: var(--c); background: color-mix(in srgb, var(--c) 9%, transparent); border: 1px solid transparent; transition: .15s; }
.inv .inv-chip b { font-weight: 700; }
.inv .inv-chip:hover, .inv .inv-chip.active { border-color: var(--c); }
.inv .inv-chip.active { background: var(--c); color: #fff; }
.inv .inv-table thead th { background: var(--inv-soft); font-size: 11.5px; font-weight: 600; text-transform: uppercase; letter-spacing: .04em; color: var(--coa-muted); border-bottom: 1px solid var(--coa-border); padding: 11px 14px; white-space: nowrap; }
.inv .inv-table td { padding: 12px 14px; border-color: var(--coa-border); font-size: 13.5px; }
.inv .inv-table tbody tr:not(.inv-edge):not(.inv-day):hover td { background: color-mix(in srgb, var(--coa-brand) 3%, transparent); }
.inv .inv-table th:first-child, .inv .inv-table td:first-child { padding-left: 20px; }
.inv .inv-table th:last-child, .inv .inv-table td:last-child { padding-right: 20px; }
.inv .inv-edge td { background: var(--inv-soft); font-weight: 600; font-size: 13px; }
.inv .inv-close td { border-top: 2px solid var(--coa-border); }
.inv .inv-day td { background: transparent; padding-top: 16px; padding-bottom: 6px; border-bottom: 1px solid var(--coa-border); }
.inv .inv-day:hover td { background: transparent !important; }
.inv .inv-day-date { font-size: 12px; font-weight: 700; letter-spacing: .04em; text-transform: uppercase; color: var(--coa-brand); }
.inv .inv-day-count { font-size: 12px; color: var(--coa-muted); margin-left: 8px; }
.inv .inv-time { font-variant-numeric: tabular-nums; color: var(--coa-muted); font-size: 13px; white-space: nowrap; }
.inv .inv-table tbody tr:not(.inv-day):not(.inv-edge) td { border-bottom: 1px solid color-mix(in srgb, var(--coa-border) 60%, transparent); }
.inv .inv-qty { min-width: 52px; }
.inv .inv-move { display: inline-flex; align-items: center; gap: 9px; font-weight: 500; }
.inv .inv-move-icon { width: 30px; height: 30px; border-radius: 9px; display: grid; place-items: center; font-size: 14px; color: var(--c); background: color-mix(in srgb, var(--c) 12%, transparent); }
.inv .inv-product-link { font-weight: 600; color: var(--bs-body-color); text-decoration: none; display: block; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.inv .inv-product-link:hover { color: var(--coa-brand); }
.inv .inv-ref { color: var(--coa-brand); text-decoration: none; font-weight: 500; }
.inv .inv-ref i { font-size: 10px; opacity: .6; }
.inv .inv-ref:hover { text-decoration: underline; }
.inv .inv-qty { display: inline-block; min-width: 44px; text-align: center; padding: 2px 8px; border-radius: 7px; font-weight: 600; font-variant-numeric: tabular-nums; font-size: 13px; }
.inv .inv-qty.in { color: #15803d; background: rgba(22, 163, 74, .1); }
.inv .inv-qty.out { color: #b91c1c; background: rgba(220, 38, 38, .1); }
.inv .inv-bal { font-weight: 700; font-variant-numeric: tabular-nums; }
.inv .inv-bal.strong { color: var(--coa-brand); font-size: 15px; }
.inv .inv-user { width: 26px; height: 26px; border-radius: 50%; display: grid; place-items: center; font-size: 10.5px; font-weight: 700; color: var(--coa-brand); background: color-mix(in srgb, var(--coa-brand) 10%, transparent); flex-shrink: 0; }
.inv .inv-empty { text-align: center; padding: 48px 12px; color: var(--coa-muted); }
.inv .inv-empty i { font-size: 34px; display: block; margin-bottom: 8px; opacity: .6; }
.inv .inv-foot { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 10px; padding: 12px 20px; border-top: 1px solid var(--coa-border); }
.inv .inv-foot .pagination { margin: 0; }

@media (max-width: 991.98px) {
    .inv .inv-flow { flex-wrap: wrap; }
    .inv .inv-flow-step { flex: 1 1 calc(50% - 10px); }
    .inv .inv-flow-op { display: none; }
    .inv .inv-stats { grid-template-columns: repeat(2, 1fr); }
    .inv .inv-now { border-left: 0; padding-left: 0; text-align: left; width: 100%; }
    .inv .inv-search { min-width: 0; flex-grow: 1; }
}
@media print {
    .inv .coa-hero p { display: none; }
    .inv .inv-card, .inv .inv-flow-step, .inv .inv-stat { box-shadow: none; break-inside: avoid; }
}
</style>
@endpush

@push('scripts')
<script>
(function () {
    var form = document.getElementById('invForm');
    if (!form) return;
    form.querySelectorAll('.js-range').forEach(function (button) {
        button.addEventListener('click', function () {
            document.getElementById('invFrom').value = button.dataset.from;
            document.getElementById('invTo').value = button.dataset.to;
            form.submit();
        });
    });
    // Picking a product, shop or movement shows it straight away.
    ['invProduct', 'invShop', 'invType'].forEach(function (id) {
        var el = document.getElementById(id);
        if (el) el.addEventListener('change', function () {
            // A new shop may not have the chosen product.
            if (id === 'invShop') {
                var product = document.getElementById('invProduct');
                if (product.tomselect) product.tomselect.clear(true); else product.value = '';
            }
            form.submit();
        });
    });
})();
</script>
@endpush
