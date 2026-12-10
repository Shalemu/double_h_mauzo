<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

/**
 * The general ledger. Every money movement is one entry whose lines debit
 * and credit accounts by equal totals. Entries are never edited: a change
 * is a reversing entry plus a new one.
 *
 * Automatic posting (Accounting › Posting Settings) writes an entry for each
 * sale, purchase, supplier payment and expense, using the account mapping.
 */
return new class extends Migration
{
    private array $permissions = ['accounts.posting'];

    public function up(): void
    {
        Schema::create('journal_entries', function (Blueprint $table) {
            $table->id();
            $table->string('entry_number', 30)->unique();
            $table->date('entry_date');
            $table->string('description');
            $table->string('reference', 100)->nullable();
            // What created it: "manual", "reversal", or the record it was
            // posted from (sale, purchase, supplier_payment, expense).
            $table->string('source_type', 50)->default('manual');
            $table->unsignedBigInteger('source_id')->nullable();
            $table->string('status', 10)->default('posted'); // posted | reversed
            $table->decimal('total', 15, 2)->default(0);
            $table->foreignId('shop_id')->nullable()->constrained('shops')->nullOnDelete();
            $table->foreignId('reversal_of_id')->nullable()->constrained('journal_entries')->nullOnDelete();
            $table->foreignId('reversed_by_id')->nullable()->constrained('journal_entries')->nullOnDelete();
            $table->string('reversal_reason')->nullable();
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();

            $table->index(['source_type', 'source_id', 'status']);
            $table->index('entry_date');
        });

        Schema::create('journal_entry_lines', function (Blueprint $table) {
            $table->id();
            $table->foreignId('journal_entry_id')->constrained('journal_entries')->cascadeOnDelete();
            $table->foreignId('account_id')->constrained('accounts');
            $table->decimal('debit', 15, 2)->default(0);
            $table->decimal('credit', 15, 2)->default(0);
            $table->string('memo')->nullable();
            $table->timestamps();

            $table->index('account_id');
        });

        $this->grantToManager();
    }

    public function down(): void
    {
        Schema::dropIfExists('journal_entry_lines');
        Schema::dropIfExists('journal_entries');
        DB::table('role_permissions')->whereIn('permission', $this->permissions)->delete();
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
