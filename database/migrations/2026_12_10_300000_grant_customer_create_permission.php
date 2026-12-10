<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

/** Customers › Add Customer: roles that can already list customers may add them. */
return new class extends Migration
{
    public function up(): void
    {
        $roles = DB::table('role_permissions')->where('permission', 'customers.view')->pluck('role_id')
            ->diff(DB::table('role_permissions')->where('permission', 'customers.create')->pluck('role_id'));

        DB::table('role_permissions')->insert($roles->map(fn ($roleId) => [
            'role_id' => $roleId, 'permission' => 'customers.create', 'created_at' => now(), 'updated_at' => now(),
        ])->values()->all());
    }

    public function down(): void
    {
        DB::table('role_permissions')->where('permission', 'customers.create')->delete();
    }
};
