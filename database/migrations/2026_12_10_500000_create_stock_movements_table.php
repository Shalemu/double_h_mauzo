<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

/**
 * Inventory ledger: one row per change in a product's stock (sale, purchase,
 * return, transfer, trip, adjustment...), with the balance after it. Written
 * by App\Services\Inventory\StockLedger whenever products.quantity changes;
 * history before this was rebuilt by `php artisan inventory:rebuild-ledger`.
 */
return new class extends Migration
{
    public function up(): void
    {
        Schema::create('stock_movements', function (Blueprint $t) {
            $t->id();
            $t->unsignedBigInteger('product_id');          // no FK: products are soft/force deleted, history stays
            $t->unsignedBigInteger('shop_id')->nullable();
            $t->dateTime('moved_at');
            $t->string('type', 30);                        // opening, sale, sale_return, purchase, purchase_return, transfer, trip, adjustment, import
            $t->decimal('quantity_in', 15, 3)->default(0);
            $t->decimal('quantity_out', 15, 3)->default(0);
            $t->decimal('balance_after', 15, 3);
            $t->decimal('unit_cost', 15, 2)->nullable();   // buying price at the time
            $t->string('reference')->nullable();           // "Sale #12", "INV-0005"...
            $t->string('source_type', 30)->nullable();     // sale, purchase_invoice, stock_transfer, distribution...
            $t->unsignedBigInteger('source_id')->nullable();
            $t->string('note')->nullable();
            $t->unsignedBigInteger('user_id')->nullable();
            $t->boolean('rebuilt')->default(false);        // made from history, not recorded live
            $t->timestamps();

            $t->index(['product_id', 'moved_at', 'id']);
            $t->index(['shop_id', 'moved_at']);
            $t->index(['type', 'moved_at']);
            $t->index(['source_type', 'source_id']);
        });

        // Roles that can see products may see their movements.
        $roles = DB::table('role_permissions')->where('permission', 'products.list')->pluck('role_id')->unique();
        DB::table('role_permissions')->insert($roles->map(fn ($roleId) => [
            'role_id' => $roleId, 'permission' => 'inventory.ledger', 'created_at' => now(), 'updated_at' => now(),
        ])->values()->all());
    }

    public function down(): void
    {
        DB::table('role_permissions')->where('permission', 'inventory.ledger')->delete();
        Schema::dropIfExists('stock_movements');
    }
};
