<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

/**
 * The app used to run in UTC, so every date-time it saved is 3 hours behind
 * Tanzania time. config/app.php now uses Africa/Dar_es_Salaam; this moves the
 * existing values forward 3 hours so old and new records read the same way.
 *
 * Every DATETIME/TIMESTAMP column of every table is shifted, all columns of a
 * table in one UPDATE (so no ON UPDATE CURRENT_TIMESTAMP column moves twice).
 * DATE columns (expiry dates, financial years...) are left alone.
 */
return new class extends Migration
{
    private const HOURS = 3;

    public function up(): void
    {
        $this->shift('+');
    }

    public function down(): void
    {
        $this->shift('-');
    }

    private function shift(string $sign): void
    {
        $columns = collect(DB::select(
            "select table_name as t, column_name as c from information_schema.columns
             where table_schema = database() and data_type in ('datetime', 'timestamp')
             order by table_name, ordinal_position"
        ))->groupBy('t');

        DB::transaction(function () use ($columns, $sign) {
            foreach ($columns as $table => $cols) {
                $set = $cols->map(fn ($col) => "`{$col->c}` = `{$col->c}` {$sign} interval " . self::HOURS . ' hour')->implode(', ');
                DB::statement("update `{$table}` set {$set}");
            }
        });
    }
};
