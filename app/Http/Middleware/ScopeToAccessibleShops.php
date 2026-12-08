<?php

namespace App\Http\Middleware;

use App\Models\Shops;
use App\Models\Staff;
use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

/**
 * Keeps admin-panel users inside the shops they may access
 * (Users::accessibleShopIds(), set on the Staff / User Management forms).
 *
 * For someone limited to some shops it:
 *  - always keeps an active shop selected (session active_shop_id) and makes
 *    it one of theirs. Admin pages read that session value, so they show
 *    only that shop; with several shops the navbar switcher moves between them.
 *    There is no "All shops" view for a limited user;
 *  - fills an empty ?shop= filter (which means "all shops") with the active shop;
 *  - refuses any request naming another shop in the URL ({shop}, {shopId},
 *    {store}), the ?shop= filter, or a shop_id / store_id / from_shop_id field.
 *
 * Users who may see every shop pass straight through.
 */
class ScopeToAccessibleShops
{
    // Route parameters and request fields that name the shop being worked on.
    // to_shop_id is left out on purpose: sending stock to another shop is allowed.
    private const ROUTE_PARAMS = ['shop', 'shopId', 'store'];
    private const INPUT_FIELDS = ['shop_id', 'store_id', 'from_shop_id'];

    public function handle(Request $request, Closure $next)
    {
        $user = Auth::user();
        if (!$user || !method_exists($user, 'accessibleShopIds')) {
            return $next($request);
        }

        $allowed = $user->accessibleShopIds();
        if ($allowed === null) {
            return $next($request);
        }

        // Only the admin panel is limited here; staff POS pages already work
        // on the staff member's own shop.
        if (Staff::inPosArea()) {
            return $next($request);
        }

        if (!$allowed) {
            return $this->deny($request, 'No shop has been assigned to your account. Ask an administrator for shop access.');
        }

        // Keep the active shop one of theirs.
        if (!in_array((int) session('active_shop_id'), $allowed, true)) {
            session(['active_shop_id' => $allowed[0]]);
        }
        $active = (int) session('active_shop_id');

        foreach (self::ROUTE_PARAMS as $param) {
            $value = $request->route($param);
            if ($value === null) {
                continue;
            }
            $id = $value instanceof Shops ? $value->id : $value;
            if (!in_array((int) $id, $allowed, true)) {
                return $this->deny($request);
            }
        }

        if ($request->query->has('shop')) {
            $shop = $request->query('shop');
            if ($shop === null || $shop === '') {
                $request->query->set('shop', (string) $active);
            } elseif (!in_array((int) $shop, $allowed, true)) {
                return $this->deny($request);
            }
        }

        foreach (self::INPUT_FIELDS as $field) {
            $value = $request->input($field);
            if ($value !== null && $value !== '' && !in_array((int) $value, $allowed, true)) {
                return $this->deny($request);
            }
        }

        return $next($request);
    }

    private function deny(Request $request, string $message = 'You do not have access to this shop.')
    {
        if ($request->expectsJson()) {
            return response()->json(['message' => $message], 403);
        }

        abort(403, $message);
    }
}
