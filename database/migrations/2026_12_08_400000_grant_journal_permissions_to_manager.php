<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

/**
 * Accounting › Journal Entries: the manager role may view the ledger and
 * post / reverse manual entries.
 */
return new class extends Migration
{
    private array $permissions = ['journal.view', 'journal.create'];

    public function up(): void
    {
        if (!DB::table('roles')->where('id', 2)->exists()) {
            return;
        }

        $existing = DB::table('role_permissions')->where('role_id', 2)->pluck('permission')->all();

        DB::table('role_permissions')->insert(collect($this->permissions)->diff($existing)->map(fn ($key) => [
            'role_id' => 2, 'permission' => $key, 'created_at' => now(), 'updated_at' => now(),
        ])->values()->all());
    }

    public function down(): void
    {
        DB::table('role_permissions')->whereIn('permission', $this->permissions)->delete();
    }
};
