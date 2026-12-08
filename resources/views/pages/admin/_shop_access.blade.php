{{--
    "Shop access" field: which shops this person may see and work in.
    Saved by Users::syncShopAccess(); enforced by ScopeToAccessibleShops.

    @include('pages.admin._shop_access', [
        'prefix'      => 'unique id prefix',
        'shops'       => shops the signed-in person may hand out,
        'mode'        => 'own' | 'selected' | 'all',
        'selected'    => [shop ids already ticked],
        'withOwn'     => true on staff forms ("only their own shop"),
        'canGrantAll' => false when the signed-in person is limited to some shops,
    ])
--}}
@php
    $mode = old('shop_access', $mode);
    $selected = collect(old('access_shop_ids', $selected ?? []))->map(fn ($id) => (int) $id)->all();
    $withOwn = $withOwn ?? false;
    $canGrantAll = $canGrantAll ?? true;
    if ($mode === 'all' && !$canGrantAll) $mode = 'selected';
    if ($mode === 'own' && !$withOwn) $mode = 'selected';
@endphp

<div class="shop-access-field" data-shop-access>
    <label class="form-label fw-semibold mb-1"><i class="bi bi-shop"></i> Shop access</label>
    <small class="text-muted d-block mb-2">
        Which shops this person can see on the admin pages they have permission for.
        With more than one shop they switch between them from the top bar.
    </small>

    <div class="d-flex flex-wrap gap-3 mb-2">
        @if($withOwn)
            <div class="form-check">
                <input class="form-check-input" type="radio" name="shop_access" value="own" id="{{ $prefix }}-access-own" {{ $mode === 'own' ? 'checked' : '' }}>
                <label class="form-check-label" for="{{ $prefix }}-access-own">Only their own shop</label>
            </div>
        @endif
        <div class="form-check">
            <input class="form-check-input" type="radio" name="shop_access" value="selected" id="{{ $prefix }}-access-selected" {{ $mode === 'selected' ? 'checked' : '' }}>
            <label class="form-check-label" for="{{ $prefix }}-access-selected">{{ $withOwn ? 'Their shop and selected shops' : 'Selected shops' }}</label>
        </div>
        @if($canGrantAll)
            <div class="form-check">
                <input class="form-check-input" type="radio" name="shop_access" value="all" id="{{ $prefix }}-access-all" {{ $mode === 'all' ? 'checked' : '' }}>
                <label class="form-check-label" for="{{ $prefix }}-access-all">All shops</label>
            </div>
        @endif
    </div>

    <div class="border rounded p-2 {{ $mode === 'selected' ? '' : 'd-none' }}" data-shop-access-list style="max-height:180px; overflow-y:auto;">
        @forelse($shops as $accessShop)
            <div class="form-check">
                <input class="form-check-input" type="checkbox" name="access_shop_ids[]" value="{{ $accessShop->id }}"
                       id="{{ $prefix }}-access-shop-{{ $accessShop->id }}" {{ in_array($accessShop->id, $selected, true) ? 'checked' : '' }}>
                <label class="form-check-label" for="{{ $prefix }}-access-shop-{{ $accessShop->id }}">{{ $accessShop->label }}</label>
            </div>
        @empty
            <span class="text-muted small">No shops available.</span>
        @endforelse
    </div>
</div>

@once
    <script>
    document.addEventListener('change', function (event) {
        if (!event.target.matches('[data-shop-access] input[name="shop_access"]')) return;
        const field = event.target.closest('[data-shop-access]');
        field.querySelector('[data-shop-access-list]').classList.toggle('d-none', event.target.value !== 'selected');
    });
    </script>
@endonce
