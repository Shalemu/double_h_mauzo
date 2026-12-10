<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\Account;
use App\Models\ProductCategory;
use App\Services\Accounting\AccountMappingService;
use Illuminate\Http\Request;

/**
 * Account mapping: which account the automatic postings use for each payment
 * method, retail / wholesale sales, product categories, customer and supplier
 * credit, expenses and so on. Permission: accounts.mapping.
 */
class AccountMappingController extends Controller
{
    public function __construct(private AccountMappingService $service)
    {
    }

    public function index(Request $request)
    {
        $sections = $this->service->sections();
        $mappings = $this->service->mappings();
        $overrides = $this->service->categoryOverrides();

        // Unmapped boxes per tab (category overrides are optional, so not counted).
        $total = 0;
        $mapped = 0;
        foreach ($sections as $key => $section) {
            $missing = 0;
            foreach ($section['items'] as $item) {
                foreach ($item['purposes'] as $purpose) {
                    $total++;
                    $mappings->has(AccountMappingService::key($item['type'], $item['id'], $purpose)) ? $mapped++ : $missing++;
                }
            }
            $sections[$key]['missing'] = $missing;
        }

        $tab = array_key_exists($request->query('tab'), $sections) ? $request->query('tab') : array_key_first($sections);

        return view('pages.accounting.account_mapping.index', [
            'sections' => $sections,
            'mappings' => $mappings,
            'overrides' => $overrides,
            'productCategories' => ProductCategory::orderBy('name')->get(['id', 'name']),
            'options' => $this->optionsByPurpose(),
            'purposes' => AccountMappingService::PURPOSES,
            'progress' => ['total' => $total, 'mapped' => $mapped],
            'activeTab' => $tab,
        ]);
    }

    public function update(Request $request)
    {
        $request->validate([
            'mappings' => ['nullable', 'array'],
            'tab' => ['nullable', 'string'],
        ]);

        $changed = $this->service->save($request->input('mappings', []));

        return redirect()->route('accounting.mapping.index', ['tab' => $request->input('tab')])
            ->with('success', $changed ? "Account mapping saved ({$changed} " . str('change')->plural($changed) . ').' : 'Nothing changed.');
    }

    public function applySuggested(Request $request)
    {
        $filled = $this->service->applySuggested();

        return redirect()->route('accounting.mapping.index', ['tab' => $request->input('tab')])
            ->with('success', $filled
                ? "Suggested mapping applied to {$filled} empty " . str('box')->plural($filled) . '. Nothing already mapped was changed.'
                : 'Every box with a suggested account is already mapped.');
    }

    /**
     * The accounts each purpose may take, grouped for the select:
     * purpose => [group label => [[id, code, name, inactive]]].
     * Groups are "Category › Parent › Parent".
     */
    private function optionsByPurpose(): array
    {
        $accounts = Account::with('category')->orderBy('code')->get();
        $byId = $accounts->keyBy('id');

        $path = function (Account $account) use ($byId) {
            $names = [];
            $seen = [];
            $parent = $byId[$account->parent_id] ?? null;
            while ($parent && !isset($seen[$parent->id])) {
                $seen[$parent->id] = true;
                array_unshift($names, $parent->name);
                $parent = $byId[$parent->parent_id] ?? null;
            }

            return implode(' › ', array_merge([$account->category?->name ?? 'Other'], $names));
        };

        $options = [];
        foreach (array_keys(AccountMappingService::PURPOSES) as $purpose) {
            foreach ($accounts as $account) {
                if ($this->service->allows($purpose, $account)) {
                    $options[$purpose][$path($account)][] = [
                        'id' => $account->id,
                        'code' => $account->code,
                        'name' => $account->name,
                        'inactive' => !$account->isActive(),
                    ];
                }
            }
        }

        return $options;
    }
}
