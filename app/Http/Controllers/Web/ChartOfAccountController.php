<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\Account;
use App\Models\AccountCategory;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Validation\Rule;
use Illuminate\Validation\ValidationException;

/**
 * Chart of accounts: the categories (Assets, Liabilities, Equity, Income,
 * Expenses and any added) and the accounts under them, as parent accounts
 * (headings that total) and child accounts (the ones posted to).
 *
 * Permissions (config/panel_routes.php): accounts.view to see the chart,
 * accounts.manage to change it.
 */
class ChartOfAccountController extends Controller
{
    public function index()
    {
        $categories = AccountCategory::with(['accounts' => fn ($q) => $q->orderBy('code')])
            ->orderBy('code')
            ->get();

        // Each category's accounts as one list in tree order, every row knowing
        // its depth and the ids of the accounts above it (for the indent and
        // for expand/collapse and search in the page).
        $tree = $categories->map(fn (AccountCategory $category) => (object) [
            'category' => $category,
            'theme' => $category->theme(),
            'rows' => self::flatten($category->accounts),
        ]);

        $all = $categories->flatMap->accounts;

        return view('pages.accounting.chart_of_accounts.index', [
            'categories' => $categories,
            'tree' => $tree,
            'canManage' => Auth::user()->hasPermission('accounts.manage'),
            'canLedger' => Auth::user()->hasPermission('ledger.view'),
            'stats' => [
                'categories' => $categories->count(),
                'parents' => $all->where('is_parent', true)->count(),
                'children' => $all->where('is_parent', false)->count(),
                'system' => $all->where('is_system', true)->count(),
                'inactive' => $all->where('status', 'inactive')->count(),
            ],
        ]);
    }

    /**
     * Accounts of one category in tree order (code order among siblings):
     * [{account, depth, ancestors: [ids], childCount}]. Accounts whose parent
     * is missing or in another category are listed at the top level.
     */
    private static function flatten($accounts): array
    {
        $ids = $accounts->pluck('id')->all();
        $byParent = $accounts->sortBy('code')->groupBy(fn ($a) => in_array($a->parent_id, $ids) ? $a->parent_id : 0);
        $rows = [];

        $walk = function ($parentKey, int $depth, array $ancestors) use (&$walk, &$rows, $byParent) {
            foreach ($byParent[$parentKey] ?? [] as $account) {
                $rows[] = (object) [
                    'account' => $account,
                    'depth' => $depth,
                    'ancestors' => $ancestors,
                    'childCount' => count($byParent[$account->id] ?? []),
                ];
                if ($depth < 20) { // guards against a parent loop in bad data
                    $walk($account->id, $depth + 1, [...$ancestors, $account->id]);
                }
            }
        };
        $walk(0, 0, []);

        return $rows;
    }

    /*
    |--------------------------------------------------------------------------
    | Accounts
    |--------------------------------------------------------------------------
    */

    // New account; category, level and parent can be preset from the chart's quick-add buttons.
    public function createAccount(Request $request)
    {
        return $this->accountForm(new Account([
            'account_category_id' => $request->query('category'),
            'parent_id' => $request->query('parent'),
            'is_parent' => $request->query('level') === 'parent',
            'status' => 'active',
            'is_system' => false,
            'allow_manual_posting' => true,
        ]));
    }

    public function editAccount(Account $account)
    {
        return $this->accountForm($account);
    }

    private function accountForm(Account $account)
    {
        $categories = AccountCategory::orderBy('code')->get();
        $accounts = Account::orderBy('code')->get();

        // Parent accounts in tree order, with their depth for the indent. An
        // account can't go under itself or under one of its own sub-accounts.
        $parentOptions = $categories->flatMap(fn ($category) => self::flatten($accounts->where('account_category_id', $category->id)))
            ->filter(fn ($row) => $row->account->is_parent)
            ->reject(fn ($row) => $account->exists && ($row->account->id === $account->id || in_array($account->id, $row->ancestors)))
            ->values();

        return view('pages.accounting.chart_of_accounts.account_form', [
            'account' => $account,
            'categories' => $categories,
            'parentOptions' => $parentOptions,
            'hasChildren' => $account->exists && $account->children()->exists(),
            'hasPostings' => $account->exists && $account->hasPostings(),
            // What the form needs to filter parents, suggest codes and draw the preview.
            'accountsData' => $accounts->map(fn ($a) => [
                'id' => $a->id, 'code' => $a->code, 'name' => $a->name,
                'category' => $a->account_category_id, 'parent' => $a->parent_id, 'isParent' => $a->is_parent,
            ])->values(),
            'categoriesData' => $categories->map(fn ($c) => [
                'id' => $c->id, 'code' => $c->code, 'name' => $c->name,
                'balance' => $c->normal_balance, 'types' => $c->typeSuggestions(), 'theme' => $c->theme(),
            ])->values(),
        ]);
    }

    public function storeAccount(Request $request)
    {
        $data = $this->validateAccount($request);

        Account::create($data + ['created_by' => Auth::id(), 'updated_by' => Auth::id()]);

        return redirect()->route('accounting.accounts.index')
            ->with('success', "Account {$data['code']} - {$data['name']} created.");
    }

    public function updateAccount(Request $request, Account $account)
    {
        $data = $this->validateAccount($request, $account);

        if ($account->children()->exists()) {
            if (!$data['is_parent']) {
                throw ValidationException::withMessages(['is_parent' => 'This account has child accounts, so it must stay a parent account.']);
            }
            if ((int) $data['account_category_id'] !== (int) $account->account_category_id) {
                throw ValidationException::withMessages(['account_category_id' => 'Move or delete its child accounts before changing the category of this account.']);
            }
        }

        // Postings already sit on it: it stays a child account in the same
        // category, or the ledger and the reports would no longer add up.
        if ($account->hasPostings()) {
            if ($data['is_parent']) {
                throw ValidationException::withMessages(['is_parent' => 'Transactions are already posted to this account, so it must stay a child account.']);
            }
            if ((int) $data['account_category_id'] !== (int) $account->account_category_id) {
                throw ValidationException::withMessages(['account_category_id' => 'Transactions are already posted to this account, so its category cannot change.']);
            }
        }

        // A system account keeps its code, category and system flag: the system posts to it.
        if ($account->is_system) {
            $data['code'] = $account->code;
            $data['account_category_id'] = $account->account_category_id;
            $data['is_system'] = true;
        }

        $account->update($data + ['updated_by' => Auth::id()]);

        return redirect()->route('accounting.accounts.index')
            ->with('success', "Account {$account->code} - {$account->name} updated.");
    }

    public function destroyAccount(Account $account)
    {
        if ($account->is_system) {
            return back()->with('error', 'A system account cannot be deleted. Make it inactive instead.');
        }
        if ($account->children()->exists()) {
            return back()->with('error', "Delete or move the child accounts of {$account->name} first.");
        }
        if ($account->hasPostings()) {
            return back()->with('error', "Transactions are posted to {$account->name}, so it cannot be deleted. Make it inactive instead.");
        }

        $account->delete();

        return back()->with('success', "Account {$account->code} - {$account->name} deleted.");
    }

    private function validateAccount(Request $request, ?Account $account = null): array
    {
        $data = $request->validate([
            'account_category_id' => ['required', Rule::exists('account_categories', 'id')],
            'code' => [
                'required', 'string', 'max:20', 'regex:/^[A-Za-z0-9.\-]+$/',
                Rule::unique('accounts', 'code')->ignore($account?->id),
            ],
            'name' => ['required', 'string', 'max:255'],
            'is_parent' => ['required', 'boolean'],
            // Child accounts always sit under a parent; a parent account may sit
            // directly under its category (no parent) or under another parent.
            'parent_id' => ['nullable', 'required_if:is_parent,0', Rule::exists('accounts', 'id')->where('is_parent', true)],
            'account_type' => ['nullable', 'string', 'max:50'],
            'description' => ['nullable', 'string', 'max:1000'],
            'status' => ['required', 'in:active,inactive'],
            'is_system' => ['required', 'boolean'],
            'allow_manual_posting' => ['required', 'boolean'],
        ], [
            'code.unique' => 'Another account already uses this code.',
            'code.regex' => 'Use only letters, numbers, dots and dashes in the account code.',
            'parent_id.required_if' => 'Choose the parent account this child account belongs to.',
            'parent_id.exists' => 'Choose a parent account.',
        ]);

        $data['is_parent'] = (bool) $data['is_parent'];

        // Parent accounts only total their children: nothing is posted to them.
        if ($data['is_parent']) {
            $data['allow_manual_posting'] = false;
        }

        if (!empty($data['parent_id'])) {
            $parent = Account::find($data['parent_id']);
            if ((int) $parent->account_category_id !== (int) $data['account_category_id']) {
                throw ValidationException::withMessages(['parent_id' => 'The parent account must be in the same category.']);
            }
            if ($account && (int) $parent->id === (int) $account->id) {
                throw ValidationException::withMessages(['parent_id' => 'An account cannot be its own parent.']);
            }
            // Walk up from the new parent: meeting this account means a loop.
            for ($up = $parent, $guard = 0; $account && $up && $guard < 50; $up = $up->parent, $guard++) {
                if ((int) $up->id === (int) $account->id) {
                    throw ValidationException::withMessages(['parent_id' => 'An account cannot go under one of its own sub-accounts.']);
                }
            }
        } else {
            $data['parent_id'] = null;
        }

        return $data;
    }

    /*
    |--------------------------------------------------------------------------
    | Categories
    |--------------------------------------------------------------------------
    */

    public function createCategory()
    {
        return view('pages.accounting.chart_of_accounts.category_form', [
            'category' => new AccountCategory(['normal_balance' => 'debit', 'status' => 'active']),
        ]);
    }

    public function editCategory(AccountCategory $category)
    {
        return view('pages.accounting.chart_of_accounts.category_form', [
            'category' => $category->loadCount('accounts'),
        ]);
    }

    public function storeCategory(Request $request)
    {
        $data = $this->validateCategory($request);

        AccountCategory::create($data + ['is_default' => false, 'created_by' => Auth::id(), 'updated_by' => Auth::id()]);

        return redirect()->route('accounting.accounts.index', ['tab' => 'categories'])
            ->with('success', "Category {$data['name']} created.");
    }

    public function updateCategory(Request $request, AccountCategory $category)
    {
        $data = $this->validateCategory($request, $category);

        // A default category keeps its name and normal balance: the chart is built on them.
        if ($category->is_default) {
            $data['name'] = $category->name;
            $data['normal_balance'] = $category->normal_balance;
        }

        $category->update($data + ['updated_by' => Auth::id()]);

        return redirect()->route('accounting.accounts.index', ['tab' => 'categories'])
            ->with('success', "Category {$category->name} updated.");
    }

    public function destroyCategory(AccountCategory $category)
    {
        if ($category->is_default) {
            return back()->with('error', 'The default categories cannot be deleted.');
        }
        if ($category->accounts()->exists()) {
            return back()->with('error', "Delete or move the accounts in {$category->name} first.");
        }

        $category->delete();

        return back()->with('success', "Category {$category->name} deleted.");
    }

    private function validateCategory(Request $request, ?AccountCategory $category = null): array
    {
        return $request->validate([
            'code' => [
                'required', 'string', 'max:20', 'regex:/^[A-Za-z0-9.\-]+$/',
                Rule::unique('account_categories', 'code')->ignore($category?->id),
            ],
            'name' => ['required', 'string', 'max:100', Rule::unique('account_categories', 'name')->ignore($category?->id)],
            'normal_balance' => ['required', 'in:debit,credit'],
            'description' => ['nullable', 'string', 'max:255'],
            'status' => ['required', 'in:active,inactive'],
        ], [
            'code.unique' => 'Another category already uses this code.',
            'name.unique' => 'A category with this name already exists.',
        ]);
    }
}
