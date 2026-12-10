<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Builder;

/**
 * A shop staff member: a row in `users` with user_type = 'staff'.
 *
 * Staff::query() only ever sees staff rows, and Users queries hand staff rows
 * back as this class (see Users::newFromBuilder), so auth()->user() for a
 * staff member is a Staff.
 */
class Staff extends Users
{
    protected $fillable = [
        'first_name',
        'last_name',
        'phone',
        'email',
        'shop_id',
        'role_id',
        'wages',
        'password',
    ];

    protected $appends = ['full_name'];

    protected static function booted(): void
    {
        parent::booted(); // shared Users behaviour (e.g. revoking API tokens on delete)

        static::addGlobalScope('staff', fn (Builder $q) => $q->where('users.user_type', self::TYPE_STAFF));

        static::creating(function (Staff $staff) {
            $staff->user_type = self::TYPE_STAFF;
            $staff->verified = true;
            $staff->username ??= self::freeUsername($staff->phone);
        });

        static::saving(function (Staff $staff) {
            $staff->name = trim($staff->first_name . ' ' . $staff->last_name);
            $staff->email = $staff->email ?: null;
        });
    }

    /**
     * The logged-in staff member while they are in the staff POS area
     * (see inPosArea); null when nobody, or an admin, is logged in.
     *
     * A staff member whose role also has admin-panel permissions uses the
     * admin pages as an admin-panel user would, so on those pages this is
     * null and the shared controllers/views take their admin path (shop
     * access is still limited by ScopeToAccessibleShops). Use
     * auth()->user()->isStaff() to ask "is this account a staff account".
     */
    public static function current(): ?self
    {
        $user = auth()->user();

        if (!$user instanceof self) {
            return null;
        }

        return (!request()->route() || self::inPosArea()) ? $user : null;
    }

    /**
     * Is this request for the staff POS area: the routes behind the `staff`
     * middleware (routes/web.php). Checked by middleware, not by name: the
     * admin Staff page is named staff.manage.* but is an admin-panel page.
     */
    public static function inPosArea(): bool
    {
        $route = request()->route();

        return $route && in_array('staff', $route->gatherMiddleware(), true);
    }

    /**
     * Staff and admins share one morph type, so notifications and expenses
     * created as a Staff are found again through auth()->user().
     */
    public function getMorphClass()
    {
        return Users::class;
    }

    // Relationships
    public function shop()
    {
        return $this->belongsTo(Shops::class, 'shop_id');
    }

    public function orders()
    {
        return $this->hasMany(Order::class, 'staff_id');
    }

    // Staff get exactly what their role grants: POS permissions for the staff
    // area, and any admin-panel permissions ticked on Roles & Permissions.
    public function hasPermission(string $permission): bool
    {
        return $this->role && in_array($permission, $this->role->permissionKeys(), true);
    }

    // Into the admin panel only when their role has admin-panel permissions
    // (Users::hasAnyPanelPermission), and only for the shops they may access.
    public function isAdminTier(): bool
    {
        return $this->hasAnyPanelPermission();
    }

    // Never everything: a staff role is always checked permission by permission.
    public function hasFullAccess(): bool
    {
        return false;
    }

    public function getFullNameAttribute()
    {
        return $this->first_name . ' ' . $this->last_name;
    }

    /**
     * What to show next to the name in lists: the shop for someone who works
     * in one shop, the position (role) for someone over several or all shops,
     * e.g. a supervisor. Load role, shop and accessShops(Count) first.
     */
    public function workplaceLabel(): string
    {
        $position = $this->role ? ucwords($this->role->name) : 'Staff';
        $shopCount = $this->access_shops_count ?? $this->accessShops->count();

        return $this->all_shops || $shopCount > 1 ? $position : ($this->shop?->name ?? $position);
    }

    private static function freeUsername(?string $phone): string
    {
        foreach ([$phone, 'staff_' . $phone] as $candidate) {
            if ($candidate && !Users::withTrashed()->where('username', $candidate)->exists()) {
                return $candidate;
            }
        }

        return 'staff_' . $phone . '_' . uniqid();
    }
}
