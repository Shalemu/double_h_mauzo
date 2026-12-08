<?php

namespace App\Models;

use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Illuminate\Database\Eloquent\SoftDeletes;
use App\Models\Role; 
use Laravel\Sanctum\HasApiTokens;

/**
 * Everyone who can log in: admins and shop staff (user_type = 'staff').
 *
 * Rows with user_type 'staff' are hydrated as App\Models\Staff (single-table
 * inheritance), so auth()->user() for a staff member is a Staff instance with
 * the staff rules (its own shop, POS-only permissions).
 */
class Users extends Authenticatable
{
    use HasApiTokens, Notifiable, SoftDeletes;

    public const TYPE_STAFF = 'staff';

    protected $table = 'users';

    protected $fillable = [
        'first_name',
        'middle_name',
        'last_name',
        'name',
        'profile_image',
        'username',
        'email',
        'phone',
        'password',
        'verified',
        'verified_at',
        'role_id',
        'shop_id',
        'wages',
        'super_user',
        'all_shops',
        'user_type',
        'login_trials',
        'password_reset',
        'code',
        'expires_at',
        'admin_id',
        'sync_status',
    ];

    protected $hidden = ['password', 'remember_token'];

    protected $casts = [
        'verified' => 'boolean',
        'super_user' => 'boolean',
        'all_shops' => 'boolean',
        'password_reset' => 'boolean',
        'verified_at' => 'datetime',
        'expires_at' => 'datetime',
        'deleted_at' => 'datetime',
    ];

    protected static function booted(): void
    {
        // A removed person must not keep using the mobile app: revoke all
        // their API tokens (Staff calls parent::booted() so this applies to staff too).
        static::deleted(fn (Users $user) => $user->tokens()->delete());
    }

    /**
     * Hydrate staff rows as Staff so every query on users (auth included)
     * hands back the right class.
     */
    public function newFromBuilder($attributes = [], $connection = null)
    {
        $attributes = (array) $attributes;

        if (static::class === self::class && ($attributes['user_type'] ?? null) === self::TYPE_STAFF) {
            $model = (new Staff)->newInstance([], true);
            $model->setRawAttributes($attributes, true);
            $model->setConnection($connection ?: $this->getConnectionName());
            $model->fireModelEvent('retrieved', false);

            return $model;
        }

        return parent::newFromBuilder($attributes, $connection);
    }

    public function isStaff(): bool
    {
        return $this->user_type === self::TYPE_STAFF;
    }

    /** Admin-panel accounts only (everyone except shop staff). */
    public function scopeNotStaff($query)
    {
        return $query->where($this->qualifyColumn('user_type'), '!=', self::TYPE_STAFF);
    }

    /**
     * {user} in admin user-management routes must never resolve to a staff
     * member — staff are managed on the Staff page.
     */
    public function resolveRouteBindingQuery($query, $value, $field = null)
    {
        $query = parent::resolveRouteBindingQuery($query, $value, $field);

        return static::class === self::class ? $query->notStaff() : $query;
    }

    public function getFullNameAttribute()
    {
        return trim($this->first_name . ' ' . $this->last_name);
    }

    //  ADD THIS
    public function role()
    {
        return $this->belongsTo(Role::class, 'role_id');
    }

      public function shop()
    {
        return $this->hasOne(\App\Models\Shops::class, 'admin_id');
    }

    /**
     * Admin-tier accounts (role_id 1 "Super Admin", role_id 2 "Admin", or
     * the super_user flag) aren't tied to a single owned shop — they can
     * see and manage every shop.
     */
    public function isAdminTier(): bool
    {
        return in_array($this->role_id, [1, 2]) || (bool) $this->super_user || $this->hasAnyPanelPermission();
    }

    /**
     * The "admin" role (id 1) and super users can do everything; every other
     * admin-panel role only what's ticked on Roles & Permissions.
     */
    public function hasFullAccess(): bool
    {
        return (int) $this->role_id === 1 || (bool) $this->super_user;
    }

    public function hasPermission(string $permission): bool
    {
        return $this->hasFullAccess()
            || ($this->role && in_array($permission, $this->role->permissionKeys(), true));
    }

    /**
     * Any admin-panel permission at all — what lets a custom role into the
     * admin panel (staff "POS …" permissions don't count).
     */
    public function hasAnyPanelPermission(): bool
    {
        if (!$this->role) {
            return false;
        }

        $staffOnly = collect(config('permissions'))
            ->filter(fn ($perms, $module) => str_starts_with($module, 'POS '))
            ->flatMap(fn ($perms) => array_keys($perms))
            ->all();

        return (bool) array_diff($this->role->permissionKeys(), $staffOnly);
    }

    /*
    |--------------------------------------------------------------------------
    | Shop access
    |--------------------------------------------------------------------------
    | Which shops this person may see and act on in the admin panel. Set on
    | the Staff / User Management forms; enforced by ScopeToAccessibleShops.
    */

    /** Shops picked for this person on the Staff / User Management form. */
    public function accessShops()
    {
        return $this->belongsToMany(Shops::class, 'shop_user', 'user_id', 'shop_id')->withTimestamps();
    }

    /** @var array<int>|null|false  false = not worked out yet this request */
    private $accessibleShopIdsCache = false;

    /**
     * Shop ids this person may work in, or null for every shop.
     * Full-access accounts and "all shops" accounts get null; everyone else
     * gets the shops picked for them plus their own shop (staff).
     */
    public function accessibleShopIds(): ?array
    {
        if ($this->accessibleShopIdsCache !== false) {
            return $this->accessibleShopIdsCache;
        }

        if ($this->hasFullAccess() || $this->all_shops) {
            return $this->accessibleShopIdsCache = null;
        }

        $ids = $this->accessShops()->pluck('shops.id')->map(fn ($id) => (int) $id)->all();
        if ($this->isStaff() && $this->shop_id) {
            array_unshift($ids, (int) $this->shop_id);
        }

        return $this->accessibleShopIdsCache = array_values(array_unique($ids));
    }

    /** False when this person may see every shop. */
    public function isShopRestricted(): bool
    {
        return $this->accessibleShopIds() !== null;
    }

    public function canAccessShop($shopId): bool
    {
        $ids = $this->accessibleShopIds();

        return $ids === null || in_array((int) $shopId, $ids, true);
    }

    /**
     * Save the "Shop access" field of the Staff / User Management forms:
     * 'all' = every shop, otherwise exactly the shop ids given.
     */
    public function syncShopAccess(string $mode, array $shopIds = []): void
    {
        $this->forceFill(['all_shops' => $mode === 'all'])->save();
        $this->accessShops()->sync($mode === 'all' ? [] : $shopIds);
        $this->accessibleShopIdsCache = false;
    }

    public function expenses()
{
    return $this->morphMany(Expenses::class, 'created_by');
}

}
