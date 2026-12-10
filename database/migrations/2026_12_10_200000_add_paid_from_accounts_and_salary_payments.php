<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

/**
 * "Paid from": the money account (cash, bank, mobile money...) an expense, a
 * purchase or a supplier payment was paid out of. The automatic postings
 * credit that account, and a payment is refused when its balance is short.
 *
 * Salary payments: entered under Human Resource, approved, then posted to the
 * ledger (wages expense, paid from the chosen money account).
 */
return new class extends Migration
{
    private array $tables = ['expenses', 'purchase_invoices', 'credit_payments'];

    // Manager role: may see, enter and approve salary payments.
    private array $permissions = ['salaries.view', 'salaries.manage', 'salaries.approve'];

    public function up(): void
    {
        foreach ($this->tables as $table) {
            Schema::table($table, function (Blueprint $t) {
                $t->foreignId('paid_from_account_id')->nullable()->constrained('accounts')->nullOnDelete();
            });
        }

        Schema::create('salary_payments', function (Blueprint $t) {
            $t->id();
            $t->foreignId('staff_id')->constrained('users');
            $t->foreignId('shop_id')->nullable()->constrained('shops')->nullOnDelete();
            $t->char('period', 7);                       // YYYY-MM the salary is for
            $t->decimal('amount', 15, 2);
            $t->foreignId('paid_from_account_id')->nullable()->constrained('accounts')->nullOnDelete();
            $t->string('note')->nullable();
            $t->string('status', 20)->default('pending'); // pending | approved | rejected | cancelled
            $t->string('status_reason')->nullable();      // why it was rejected or cancelled
            $t->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $t->foreignId('approved_by')->nullable()->constrained('users')->nullOnDelete();
            $t->timestamp('approved_at')->nullable();
            $t->foreignId('journal_entry_id')->nullable()->constrained('journal_entries')->nullOnDelete();
            $t->timestamps();

            $t->index(['period', 'status']);
            $t->index(['staff_id', 'period']);
        });

        if (DB::table('roles')->where('id', 2)->exists()) {
            $existing = DB::table('role_permissions')->where('role_id', 2)->pluck('permission')->all();
            DB::table('role_permissions')->insert(collect($this->permissions)->diff($existing)->map(fn ($key) => [
                'role_id' => 2, 'permission' => $key, 'created_at' => now(), 'updated_at' => now(),
            ])->values()->all());
        }
    }

    public function down(): void
    {
        DB::table('role_permissions')->whereIn('permission', $this->permissions)->delete();
        Schema::dropIfExists('salary_payments');

        foreach ($this->tables as $table) {
            Schema::table($table, function (Blueprint $t) {
                $t->dropConstrainedForeignId('paid_from_account_id');
            });
        }
    }
};
