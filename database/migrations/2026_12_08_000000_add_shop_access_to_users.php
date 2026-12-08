<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

/**
 * Which shops each person may work in (see Users::accessibleShopIds()).
 *
 * - users.all_shops: every shop, now and in future.
 * - shop_user: the chosen shops otherwise. A staff member's own shop
 *   (users.shop_id) always counts, so staff need no rows here.
 */
return new class extends Migration
{
    public function up(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $table->boolean('all_shops')->default(false)->after('super_user');
        });

        Schema::create('shop_user', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained('users')->cascadeOnDelete();
            $table->foreignId('shop_id')->constrained('shops')->cascadeOnDelete();
            $table->timestamps();

            $table->unique(['user_id', 'shop_id']);
        });

        // Admin-panel accounts have always seen every shop: keep that.
        DB::table('users')
            ->where(fn ($q) => $q->whereNull('user_type')->orWhere('user_type', '!=', 'staff'))
            ->update(['all_shops' => true]);
    }

    public function down(): void
    {
        Schema::dropIfExists('shop_user');

        Schema::table('users', function (Blueprint $table) {
            $table->dropColumn('all_shops');
        });
    }
};
