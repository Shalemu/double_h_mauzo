<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

/**
 * Chart of accounts: one chart for the whole business (every shop and store
 * posts to the same accounts; the shop will be recorded on each posting).
 *
 * - account_categories: Assets, Liabilities, Equity, Income, Expenses (+ any added).
 * - accounts: parent accounts (headings that group and total) and child
 *   accounts (the ones transactions are posted to).
 *
 * Seeds the five categories and a starter chart for a retail/wholesale shop
 * business. Accounts marked system are the ones sales, purchases and expenses
 * will post to automatically: they keep their code and cannot be deleted.
 */
return new class extends Migration
{
    private array $permissions = ['accounts.view', 'accounts.manage'];

    public function up(): void
    {
        Schema::create('account_categories', function (Blueprint $table) {
            $table->id();
            $table->string('code', 20)->unique();
            $table->string('name', 100)->unique();
            // Side an account in this category normally carries its balance on.
            $table->string('normal_balance', 6)->default('debit');
            $table->string('description')->nullable();
            // The five default categories cannot be deleted or renamed.
            $table->boolean('is_default')->default(false);
            $table->string('status', 10)->default('active');
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->foreignId('updated_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
        });

        Schema::create('accounts', function (Blueprint $table) {
            $table->id();
            $table->foreignId('account_category_id')->constrained('account_categories')->cascadeOnDelete();
            $table->foreignId('parent_id')->nullable()->constrained('accounts')->nullOnDelete();
            $table->string('code', 20)->unique();
            $table->string('name');
            $table->boolean('is_parent')->default(false);
            $table->string('account_type', 50)->nullable();
            $table->text('description')->nullable();
            $table->string('status', 10)->default('active');
            // Accounts the system itself posts to; they cannot be deleted.
            $table->boolean('is_system')->default(false);
            $table->boolean('allow_manual_posting')->default(true);
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->foreignId('updated_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
        });

        $this->seedChart();
        $this->grantToManager();
    }

    public function down(): void
    {
        Schema::dropIfExists('accounts');
        Schema::dropIfExists('account_categories');
        DB::table('role_permissions')->whereIn('permission', $this->permissions)->delete();
    }

    private function seedChart(): void
    {
        // [code, name, normal balance, description, accounts]. An account is
        // [code, name, type, system] (a child account, posted to) or
        // [code, name, type, [accounts...]] (a parent account, any depth).
        $chart = [
            ['1000', 'Assets', 'debit', 'What the business owns: cash, bank, mobile money, stock, equipment, money customers owe.', [
                ['1100', 'Current Assets', 'Current Asset', [
                    ['1110', 'Cash and Cash Equivalents', 'Cash', [
                        ['1111', 'Cash in Hand', 'Cash', true],
                        ['1112', 'Cash at Bank', 'Bank', [
                            ['1112-01', 'CRDB Bank', 'Bank', false],
                            ['1112-02', 'NMB Bank', 'Bank', false],
                            ['1112-03', 'NBC Bank', 'Bank', false],
                            ['1112-04', 'Equity Bank', 'Bank', false],
                        ]],
                        ['1113', 'Mobile Money', 'Mobile Money', [
                            ['1113-01', 'M-Pesa', 'Mobile Money', false],
                            ['1113-02', 'Airtel Money', 'Mobile Money', false],
                            ['1113-03', 'Tigo Pesa', 'Mobile Money', false],
                            ['1113-04', 'HaloPesa', 'Mobile Money', false],
                        ]],
                    ]],
                    ['1120', 'Accounts Receivable', 'Accounts Receivable', true],
                    ['1130', 'Inventory', 'Inventory', true],
                    ['1140', 'Prepaid Expenses', 'Prepayments', false],
                ]],
                ['1200', 'Non-Current Assets', 'Fixed Asset', [
                    ['1210', 'Property and Equipment', 'Fixed Asset', false],
                    ['1220', 'Furniture and Fixtures', 'Fixed Asset', false],
                    ['1230', 'Motor Vehicles', 'Fixed Asset', false],
                    ['1240', 'Accumulated Depreciation', 'Accumulated Depreciation', false],
                ]],
            ]],
            ['2000', 'Liabilities', 'credit', 'What the business owes: suppliers, loans, taxes payable.', [
                ['2100', 'Current Liabilities', 'Accounts Payable', [
                    ['2101', 'Supplier Credit (Creditors)', 'Accounts Payable', true],
                    ['2102', 'Accrued Expenses', 'Accrued Expenses', false],
                    ['2103', 'Taxes Payable', 'Taxes Payable', false],
                ]],
                ['2200', 'Long-term Liabilities', 'Long-term Loan', [
                    ['2201', 'Loans', 'Long-term Loan', false],
                ]],
            ]],
            ['3000', 'Equity', 'credit', "The owners' stake: capital put in and profits kept in the business.", [
                ['3100', "Owner's Equity", 'Owner Capital', [
                    ['3101', 'Owner Capital', 'Owner Capital', true],
                    ['3102', 'Retained Earnings', 'Retained Earnings', true],
                    ['3103', 'Drawings', 'Drawings', false],
                ]],
            ]],
            ['4000', 'Income', 'credit', 'Revenue earned: retail and wholesale sales, delivery charges, other income.', [
                ['4100', 'Sales Revenue', 'Operating Revenue', [
                    ['4101', 'Retail Sales', 'Operating Revenue', true],
                    ['4102', 'Wholesale Sales', 'Operating Revenue', true],
                    ['4103', 'Sales Returns', 'Sales Returns', true],
                    ['4104', 'Discounts Given', 'Discounts Given', true],
                ]],
                ['4200', 'Other Income', 'Other Income', [
                    ['4201', 'Delivery & Shipping Income', 'Other Income', true],
                    ['4202', 'Other Income', 'Other Income', false],
                ]],
            ]],
            ['5000', 'Expenses', 'debit', 'Costs of running the business, including the cost of goods sold.', [
                ['5100', 'Cost of Sales', 'Cost of Sales', [
                    ['5101', 'Cost of Goods Sold', 'Cost of Sales', true],
                    ['5102', 'Stock Losses & Write-offs', 'Cost of Sales', false],
                ]],
                ['5200', 'Operating Expenses', 'Operating Expense', [
                    ['5201', 'Shop Expenses', 'Operating Expense', true],
                    ['5202', 'Fixed Expenses (Rent & Bills)', 'Operating Expense', true],
                    ['5203', 'Wages & Salaries', 'Payroll', true],
                    ['5204', 'Utilities', 'Utilities', false],
                    ['5205', 'Transport', 'Operating Expense', false],
                ]],
            ]],
        ];

        foreach ($chart as [$code, $name, $balance, $description, $accounts]) {
            $categoryId = DB::table('account_categories')->insertGetId([
                'code' => $code, 'name' => $name, 'normal_balance' => $balance, 'description' => $description,
                'is_default' => true, 'status' => 'active', 'created_at' => now(), 'updated_at' => now(),
            ]);

            $this->insertAccounts($categoryId, null, $accounts);
        }
    }

    private function insertAccounts(int $categoryId, ?int $parentId, array $accounts): void
    {
        foreach ($accounts as [$code, $name, $type, $systemOrChildren]) {
            $isParent = is_array($systemOrChildren);

            $id = DB::table('accounts')->insertGetId([
                'account_category_id' => $categoryId, 'parent_id' => $parentId, 'code' => $code, 'name' => $name,
                'is_parent' => $isParent, 'account_type' => $type, 'status' => 'active',
                'is_system' => !$isParent && $systemOrChildren, 'allow_manual_posting' => !$isParent,
                'created_at' => now(), 'updated_at' => now(),
            ]);

            if ($isParent) {
                $this->insertAccounts($categoryId, $id, $systemOrChildren);
            }
        }
    }

    // The manager role (id 2) gets the new module, as with earlier modules.
    private function grantToManager(): void
    {
        if (!DB::table('roles')->where('id', 2)->exists()) {
            return;
        }

        $existing = DB::table('role_permissions')->where('role_id', 2)->pluck('permission')->all();
        $now = now();

        DB::table('role_permissions')->insert(collect($this->permissions)->diff($existing)->map(fn ($key) => [
            'role_id' => 2, 'permission' => $key, 'created_at' => $now, 'updated_at' => $now,
        ])->values()->all());
    }
};
