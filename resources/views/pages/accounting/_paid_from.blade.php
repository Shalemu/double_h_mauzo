{{--
    "Paid from" money account picker (cash, banks, mobile money). Shows account
    names only; the balance is still checked when the form is saved.
    Shows nothing when there is no chart of accounts.

    @include('pages.accounting._paid_from', [
        'purpose'  => 'expense_payment',    // mapping purpose giving the default account
        'selected' => $expense->paid_from_account_id ?? null,
        'name'     => 'paid_from_account_id',   // optional
        'label'    => 'Paid from',              // optional
        'class'    => 'mb-3',                   // optional: wrapper class
        'compact'  => false,                    // optional: just a small select (inline forms)
    ])
--}}
@php
    $moneyService = app(\App\Services\Accounting\MoneyAccounts::class);
    $moneyAccounts = $moneyService->all();
    $pfName = $name ?? 'paid_from_account_id';
    $pfLabel = $label ?? 'Paid from';
    $pfChosen = old($pfName, $selected ?? $moneyService->default($purpose ?? 'expense_payment')?->id);
    $pfId = $pfName . '_' . \Illuminate\Support\Str::random(5);
@endphp
@if($moneyAccounts->isNotEmpty())
    @php
        $pfOptions = '';
        foreach ($moneyAccounts as $moneyAccount) {
            $pfOptions .= '<option value="' . $moneyAccount->id . '"' . ((string) $pfChosen === (string) $moneyAccount->id ? ' selected' : '') . '>' . e($moneyAccount->name) . '</option>';
        }
    @endphp
    @if($compact ?? false)
        <select name="{{ $pfName }}" class="form-select form-select-sm {{ $class ?? '' }}" required aria-label="{{ $pfLabel }}" title="{{ $pfLabel }}">
            <option value="">{{ $pfLabel }}…</option>
            {!! $pfOptions !!}
        </select>
    @else
        <div class="{{ $class ?? 'mb-3' }}">
            <label class="form-label" for="{{ $pfId }}">{{ $pfLabel }} <span class="text-danger">*</span></label>
            <select name="{{ $pfName }}" id="{{ $pfId }}" class="form-select" required>
                <option value="">Choose the account the money comes out of…</option>
                {!! $pfOptions !!}
            </select>
        </div>
    @endif
@endif
