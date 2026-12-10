<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

/** Fixed expenses (rent, bills): the money account they are paid out of. */
return new class extends Migration
{
    public function up(): void
    {
        Schema::table('fixed_expenses', function (Blueprint $t) {
            $t->foreignId('paid_from_account_id')->nullable()->constrained('accounts')->nullOnDelete();
        });
    }

    public function down(): void
    {
        Schema::table('fixed_expenses', function (Blueprint $t) {
            $t->dropConstrainedForeignId('paid_from_account_id');
        });
    }
};
