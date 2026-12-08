<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;

use App\Models\Staff;
use App\Models\Shops;
use App\Models\Role;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class StaffController extends Controller
{
    /**
     * Display the staff dashboard.
     */

public function index()
{
    $staff = Staff::with(['shop', 'role', 'accessShops'])
        ->when(session('active_shop_id'), fn ($q, $shopId) => $q->where('shop_id', $shopId))
        ->latest()
        ->get();
    $shops = Shops::accessibleBy(auth()->user())->orderBy('name')->get();

    // Only show roles for normal staff
    $roles = Role::whereNotIn('name', ['admin', 'super admin'])
                 ->orderBy('name')
                 ->get();

    return view('pages.admin.staff', compact('staff', 'shops', 'roles'));
}



    /**
     * Store a new staff member.
     */
    public function store(Request $request)
    {
        // Validate input
        $validated = $request->validate([
            'first_name' => 'required|string|max:255',
            'last_name'  => 'required|string|max:255',
            // Staff live in users; phone/email are unique among staff (an admin may share them).
            'phone'      => 'required|string|max:20|unique:users,phone,NULL,id,user_type,staff',
            'email'      => 'nullable|email|max:255|unique:users,email,NULL,id,user_type,staff',
            'shop_id'    => 'required|exists:shops,id',
            'role_id'    => 'required|exists:roles,id',
            'password'   => 'required|confirmed|min:4',
            'wages'      => 'nullable|numeric|min:0',
        ] + self::shopAccessRules());

        // Create staff
        $staff = Staff::create([
            'first_name' => $validated['first_name'],
            'last_name'  => $validated['last_name'],
            'phone'      => $validated['phone'],
            'email'      => $validated['email'],
            'shop_id'    => $validated['shop_id'],
            'role_id'    => $validated['role_id'],
            'wages'      => $validated['wages'] ?? 0,
            'password'   => Hash::make($validated['password']),
        ]);

        self::saveShopAccess($staff, $validated);

        return redirect()
            ->back()
            ->with('success', 'Staff registered successfully.');
    }

  // Show edit form
public function edit($id)
{
    $staff = self::findAccessible($id)->load('accessShops');
    $shops = Shops::accessibleBy(auth()->user())->orderBy('name')->get();
    $roles = Role::whereNotIn('name', ['admin', 'super admin'])->orderBy('name')->get();

    return view('pages.admin.staff_edit', compact('staff', 'shops', 'roles'));
}

// Update staff
public function update(Request $request, $id)
{
    $staff = self::findAccessible($id);

    $validated = $request->validate([
        'first_name' => 'required|string|max:255',
        'last_name'  => 'required|string|max:255',
        'phone'      => "required|string|max:20|unique:users,phone,{$staff->id},id,user_type,staff",
        'email'      => "nullable|email|max:255|unique:users,email,{$staff->id},id,user_type,staff",
        'shop_id'    => 'required|exists:shops,id',
        'role_id'    => 'required|exists:roles,id',
        'wages'      => 'nullable|numeric|min:0',
        'password'   => 'nullable|confirmed|min:4',
    ] + self::shopAccessRules());

    $staff->first_name = $validated['first_name'];
    $staff->last_name = $validated['last_name'];
    $staff->phone = $validated['phone'];
    $staff->email = $validated['email'];
    $staff->shop_id = $validated['shop_id'];
    $staff->role_id = $validated['role_id'];
    $staff->wages = $validated['wages'] ?? 0;

    if (!empty($validated['password'])) {
        $staff->password = Hash::make($validated['password']);
    }

    $staff->save();

    self::saveShopAccess($staff, $validated);

return redirect()->route('staff.manage.index')->with('success', 'Staff updated successfully.');


}

public function destroy($id)
{
    $staff = self::findAccessible($id);
    $staff->delete();

    return redirect()->route('staff.manage.index')->with('success', 'Staff deleted successfully.');
}

/** Remove distributor duties by moving the staff member to another role. */
public function removeDistributor(Request $request, $id)
{
    $staff = self::findAccessible($id);
    $data = $request->validate([
        'role_id' => ['required', 'exists:roles,id', function ($attribute, $value, $fail) {
            if (mb_strtolower((string) Role::find($value)?->name) === 'distributor') {
                $fail('Choose a non-distributor role to remove distributor assignment.');
            }
        }],
    ]);

    $staff->role_id = $data['role_id'];
    $staff->save();

    return redirect()->route('staff.manage.index')->with('success', 'Distributor assignment removed.');
}

/*
|--------------------------------------------------------------------------
| Shop access (the "Shop access" field on the staff forms)
|--------------------------------------------------------------------------
| own      = only the shop they work in (the default)
| selected = their shop plus the shops ticked
| all      = every shop
| Someone limited to some shops can only hand out shops they have themselves.
*/

private static function shopAccessRules(): array
{
    $actor = auth()->user();

    return [
        'shop_access'       => ['nullable', 'in:own,selected,all', function ($attribute, $value, $fail) use ($actor) {
            if ($value === 'all' && $actor->isShopRestricted()) {
                $fail('You can only give access to the shops assigned to you.');
            }
        }],
        'access_shop_ids'   => 'nullable|array',
        'access_shop_ids.*' => ['integer', 'exists:shops,id', function ($attribute, $value, $fail) use ($actor) {
            if (!$actor->canAccessShop($value)) {
                $fail('You can only give access to the shops assigned to you.');
            }
        }],
    ];
}

private static function saveShopAccess(Staff $staff, array $validated): void
{
    // Field not sent: leave their shop access as it is.
    if (empty($validated['shop_access'])) {
        return;
    }

    $mode = $validated['shop_access'];
    $staff->syncShopAccess($mode, $mode === 'selected' ? ($validated['access_shop_ids'] ?? []) : []);
}

// Staff of a shop outside the signed-in person's shop access are not theirs to manage.
private static function findAccessible($id): Staff
{
    $staff = Staff::findOrFail($id);
    abort_unless(auth()->user()->canAccessShop($staff->shop_id), 403, 'You do not have access to this shop.');

    return $staff;
}

}
