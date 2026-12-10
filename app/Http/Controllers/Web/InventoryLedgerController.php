<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\Products;
use App\Models\Shops;
use App\Models\StockMovement;
use Illuminate\Http\Request;
use Illuminate\Support\Carbon;

/**
 * Inventory › Inventory Ledger: every movement of stock.
 *
 *  - With a product chosen it is that product's stock card: opening stock on
 *    the "from" date, each movement in and out with the balance after it,
 *    and the closing stock on the "to" date.
 *  - Without one it lists all movements, filtered by shop, type and dates.
 *
 * Permission: inventory.ledger. Only shops the user may work in are shown.
 */
class InventoryLedgerController extends Controller
{
    public function index(Request $request)
    {
        $shopIds = $request->user()?->accessibleShopIds();
        $shops = Shops::accessibleBy($request->user())->orderBy('type')->orderBy('name')->get(['id', 'name', 'type']);

        $filters = [
            'product' => $request->integer('product') ?: null,
            'shop' => $request->integer('shop') ?: null,
            'type' => array_key_exists($request->input('type'), StockMovement::TYPES) ? $request->input('type') : null,
            'search' => trim((string) $request->input('search')),
            'date_from' => $this->date($request->input('date_from')) ?? now()->startOfMonth()->toDateString(),
            'date_to' => $this->date($request->input('date_to')) ?? now()->toDateString(),
        ];
        if ($filters['date_from'] > $filters['date_to']) {
            [$filters['date_from'], $filters['date_to']] = [$filters['date_to'], $filters['date_from']];
        }
        if ($filters['shop'] && !$shops->contains('id', $filters['shop'])) {
            $filters['shop'] = null;
        }

        $start = Carbon::parse($filters['date_from'])->startOfDay();
        $end = Carbon::parse($filters['date_to'])->endOfDay();

        $product = $filters['product']
            ? Products::withTrashed()->with('shop:id,name,type', 'unit:id,name,short_name')
                ->when($shopIds !== null, fn ($q) => $q->whereIn('shop_id', $shopIds))
                ->find($filters['product'])
            : null;

        $view = [
            'filters' => $filters,
            'shops' => $shops,
            'types' => StockMovement::TYPES,
            'product' => $product,
            'productOptions' => $this->productOptions($shopIds, $filters['shop'], $product),
            'ranges' => [
                'Today' => [now()->toDateString(), now()->toDateString()],
                'This week' => [now()->startOfWeek()->toDateString(), now()->toDateString()],
                'This month' => [now()->startOfMonth()->toDateString(), now()->toDateString()],
                'Last month' => [now()->subMonthNoOverflow()->startOfMonth()->toDateString(), now()->subMonthNoOverflow()->endOfMonth()->toDateString()],
                'This year' => [now()->startOfYear()->toDateString(), now()->toDateString()],
                'All time' => ['2020-01-01', now()->toDateString()],
            ],
        ];

        if ($product) {
            $view['card'] = $this->stockCard($product, $start, $end, $filters['type']);
        } else {
            $view['movements'] = $this->movements($filters, $shopIds, $start, $end);
        }

        return view('pages.inventory.ledger.index', $view);
    }

    /** One product: opening, movements with running balance, closing. */
    private function stockCard(Products $product, Carbon $start, Carbon $end, ?string $type): array
    {
        $base = StockMovement::where('product_id', $product->id);

        // The balance after the last movement before the period is the opening stock.
        $opening = (float) (clone $base)->where('moved_at', '<', $start)
            ->orderByDesc('moved_at')->orderByDesc('id')->value('balance_after');

        $inPeriod = (clone $base)->whereBetween('moved_at', [$start, $end]);
        $totals = (clone $inPeriod)->selectRaw('COALESCE(SUM(quantity_in),0) qin, COALESCE(SUM(quantity_out),0) qout, COUNT(*) c')->first();

        $lines = (clone $inPeriod)
            ->when($type, fn ($q) => $q->where('type', $type))
            ->with('user:id,name')
            ->orderBy('moved_at')->orderBy('id')
            ->paginate(10)->withQueryString();

        // By type, for the summary chips.
        $byType = (clone $inPeriod)->selectRaw('type, SUM(quantity_in) qin, SUM(quantity_out) qout, COUNT(*) c')
            ->groupBy('type')->get()->keyBy('type');

        return [
            'opening' => $opening,
            'in' => (float) $totals->qin,
            'out' => (float) $totals->qout,
            'closing' => $opening + (float) $totals->qin - (float) $totals->qout,
            'count' => (int) $totals->c,
            'lines' => $lines,
            'byType' => $byType,
            'hasAny' => (clone $base)->exists(),
        ];
    }

    /** All movements matching the filters, newest first. */
    private function movements(array $filters, ?array $shopIds, Carbon $start, Carbon $end)
    {
        $query = StockMovement::query()
            ->with('product:id,name,barcode,deleted_at', 'shop:id,name,type', 'user:id,name')
            ->whereBetween('moved_at', [$start, $end])
            ->when($shopIds !== null, fn ($q) => $q->whereIn('shop_id', $shopIds))
            ->when($filters['shop'], fn ($q, $shop) => $q->where('shop_id', $shop))
            ->when($filters['type'], fn ($q, $type) => $q->where('type', $type))
            ->when($filters['search'] !== '', function ($q) use ($filters) {
                $term = '%' . $filters['search'] . '%';
                $q->where(fn ($w) => $w->where('reference', 'like', $term)
                    ->orWhereIn('product_id', Products::withTrashed()->where(fn ($p) => $p->where('name', 'like', $term)->orWhere('barcode', 'like', $term))->select('id')));
            });

        $totals = (clone $query)->selectRaw('COALESCE(SUM(quantity_in),0) qin, COALESCE(SUM(quantity_out),0) qout, COUNT(*) c, COUNT(DISTINCT product_id) p')->first();

        return [
            'lines' => $query->orderByDesc('moved_at')->orderByDesc('id')->paginate(10)->withQueryString(),
            'in' => (float) $totals->qin,
            'out' => (float) $totals->qout,
            'count' => (int) $totals->c,
            'products' => (int) $totals->p,
        ];
    }

    /** Products for the picker: "Name · Shop", in the chosen shop if one is picked. */
    private function productOptions(?array $shopIds, ?int $shopId, ?Products $selected)
    {
        $options = Products::with('shop:id,name,type')
            ->when($shopIds !== null, fn ($q) => $q->whereIn('shop_id', $shopIds))
            ->when($shopId, fn ($q, $shop) => $q->where('shop_id', $shop))
            ->orderBy('name')
            ->get(['id', 'name', 'barcode', 'shop_id', 'quantity']);

        if ($selected && !$options->contains('id', $selected->id)) {
            $options->prepend($selected);
        }

        return $options;
    }

    private function date($value): ?string
    {
        try {
            return $value ? Carbon::parse($value)->toDateString() : null;
        } catch (\Throwable) {
            return null;
        }
    }
}
