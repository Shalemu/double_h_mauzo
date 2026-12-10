<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

/**
 * Account mapping: which account the automatic postings use for each thing
 * the system records money for (a payment method's money, retail/wholesale
 * sales income, cost and stock, a product category's own accounts, expenses,
 * supplier credit…). See App\Services\Accounting\AccountMappingService.
 *
 * Also adds the two accounts the mapping needs that the starter chart lacks
 * (Suspense, Opening Balance Equity) and fills in the suggested mapping.
 */
return new class extends Migration
{
    private array $permissions = ['accounts.mapping'];

    public function up(): void
    {
        Schema::create('account_mappings', function (Blueprint $table) {
            $table->id();
            // payment_method, sale_default, product_category, general
            $table->string('item_type', 40);
            // The payment method / category id; 0 (or 1 for wholesale) for items that are not a record.
            $table->unsignedBigInteger('item_id')->default(0);
            // What the account is used for: receipt, income, cost, inventory, expense, payable…
            $table->string('purpose', 40);
            $table->foreignId('account_id')->constrained('accounts')->cascadeOnDelete();
            $table->foreignId('updated_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();

            $table->unique(['item_type', 'item_id', 'purpose'], 'account_mappings_unique');
        });

        $this->addMissingAccounts();
        app(\App\Services\Accounting\AccountMappingService::class)->applySuggested();
        $this->grantToManager();
    }

    public function down(): void
    {
        Schema::dropIfExists('account_mappings');
        DB::table('role_permissions')->whereIn('permission', $this->permissions)->delete();
    }

    private function addMissingAccounts(): void
    {
        $category = fn ($name) => DB::table('account_categories')->where('name', $name)->value('id');
        $id = fn ($code) => DB::table('accounts')->where('code', $code)->value('id');
        $add = function (array $row) {
            if (!DB::table('accounts')->where('code', $row['code'])->exists()) {
                DB::table('accounts')->insert($row + ['status' => 'active', 'created_at' => now(), 'updated_at' => now()]);
            }
        };

        // Postings with nothing mapped yet land here until someone sorts them out.
        if ($liabilities = $category('Liabilities')) {
            $add(['account_category_id' => $liabilities, 'code' => '2900', 'name' => 'Suspense', 'is_parent' => true,
                  'account_type' => 'Suspense', 'is_system' => false, 'allow_manual_posting' => false]);
            $add(['account_category_id' => $liabilities, 'parent_id' => $id('2900'), 'code' => '2901', 'name' => 'Suspense Account',
                  'is_parent' => false, 'account_type' => 'Suspense', 'is_system' => true, 'allow_manual_posting' => true]);
        }

        // Opening balances are balanced against this.
        if (($equity = $category('Equity')) && ($owners = $id('3100'))) {
            $add(['account_category_id' => $equity, 'parent_id' => $owners, 'code' => '3104', 'name' => 'Opening Balance Equity',
                  'is_parent' => false, 'account_type' => 'Opening Balance Equity', 'is_system' => true, 'allow_manual_posting' => true]);
        }
    }

    private function grantToManager(): void
    {
        if (!DB::table('roles')->where('id', 2)->exists()) {
            return;
        }

        $existing = DB::table('role_permissions')->where('role_id', 2)->pluck('permission')->all();

        DB::table('role_permissions')->insert(collect($this->permissions)->diff($existing)->map(fn ($key) => [
            'role_id' => 2, 'permission' => $key, 'created_at' => now(), 'updated_at' => now(),
        ])->values()->all());
    }
};
