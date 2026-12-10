<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;

use App\Models\FixedExpense;
use App\Models\Shops;
use App\Services\Accounting\MoneyAccounts;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;

/**
 * Fixed expenses (rent, bills). Each is paid out of a money account, whose
 * balance must cover it; automatic posting records it in the ledger.
 */
class FixedExpensesController extends Controller
{
    public function __construct(private MoneyAccounts $money)
    {
    }

    // Show all fixed expenses for a shop
    public function index($shopId)
    {
        $shop = Shops::findOrFail($shopId);
        $fixedExpenses = FixedExpense::with('paidFrom')->where('shop_id', $shop->id)->get();

        return view('pages.fixed_expenses.index', compact('shop', 'fixedExpenses'));
    }

    // Show form to create a new fixed expense
    public function create($shopId)
    {
        $shop = Shops::findOrFail($shopId);
        return view('dashboard.fixed_expenses.create', compact('shop'));
    }

    // Store new fixed expense
    public function store(Request $request, $shopId)
    {
        $request->validate([
            'title'  => 'required|string|max:255',
            'amount' => 'required|numeric|min:0',
            'note'   => 'nullable|string',
            'paid_from_account_id' => 'nullable|integer',
        ]);

        try {
            $account = $this->money->resolve($request->paid_from_account_id, 'expense_payment');
            $this->money->ensureEnough($account, (float) $request->amount);
        } catch (ValidationException $e) {
            return back()->withInput()->with('error', collect($e->errors())->flatten()->first());
        }

        FixedExpense::create([
            'shop_id' => $shopId,
            'title'   => $request->title,
            'amount'  => $request->amount,
            'note'    => $request->note,
            'paid_from_account_id' => $account?->id,
        ]);

        return back()->with('success', 'Fixed expense added successfully!');
    }

    // Update fixed expense
    public function update(Request $request, $id)
    {
        $expense = FixedExpense::findOrFail($id);

        $request->validate([
            'title' => 'required|string|max:255',
            'amount' => 'required|numeric|min:0',
            'note' => 'nullable|string',
            'paid_from_account_id' => 'nullable|integer',
        ]);

        // Only the difference has to be in the account: what this expense
        // already took from it is counted back first.
        try {
            $account = $this->money->resolve($request->paid_from_account_id ?? $expense->paid_from_account_id, 'expense_payment');
            $this->money->ensureEnough($account, (float) $request->amount, 'fixed_expense', $expense->id);
        } catch (ValidationException $e) {
            return back()->withInput()->with('error', collect($e->errors())->flatten()->first());
        }

        $expense->update([
            'title' => $request->title,
            'amount' => $request->amount,
            'note' => $request->note,
            'paid_from_account_id' => $account?->id,
        ]);

        return back()->with('success', 'Expense updated successfully');
    }

    // Delete fixed expense
    public function destroy($id)
    {
        $expense = FixedExpense::findOrFail($id);

        $expense->delete();

        return back()->with('success', 'Fixed expense deleted successfully!');
    }
}
