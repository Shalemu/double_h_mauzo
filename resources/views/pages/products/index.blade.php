@php
    $products             = $products             ?? collect();
    $categories           = $categories           ?? collect();
    $units                = $units                ?? collect();
    $shops                = $shops                ?? collect();
    $isAdminTier          = $isAdminTier          ?? false;
    $productsTotal        = $productsTotal        ?? null;
    $productsDisplayLimit = $productsDisplayLimit ?? null;
    $activeShop           = $activeShop           ?? null;
    $globalMode           = $globalMode           ?? $isAdminTier;
    $productFilter         = $productFilter         ?? 'all';
    $productPageTitle = [
        'all' => 'Manage Products',
        'in_stock' => 'In Stock Products',
        'expired' => 'Expired Products',
        'out_of_stock' => 'Out of Stock Products',
        'running_out' => 'Running Out Products',
        'expiring' => 'Expiring within 1 year',
    ][$productFilter] ?? 'Manage Products';
@endphp
@section('title', $productPageTitle)

@include('pages.products._index_styles')

@if($isAdminTier)
    <div class="alert {{ $activeShop ? 'products-shop-banner' : 'alert-secondary' }} d-flex justify-content-between align-items-center flex-wrap gap-2 mb-3">
        <div>
            @if($activeShop)
                <i class="bi bi-shop me-1"></i> Working in <strong>{{ $activeShop->name }}</strong>
            @else
                <i class="bi bi-globe me-1"></i> Viewing <strong>all shops</strong>
            @endif
        </div>
        <div class="d-flex gap-2 flex-wrap">
            <form method="POST" action="{{ route('admin.activeShop.set') }}" class="d-flex gap-2">
                @csrf
                <select name="shop_id" class="form-select" onchange="this.form.submit()" style="min-width:180px;">
                    <option value="">-- Switch shop --</option>
                    @foreach($shops as $s)
                        <option value="{{ $s->id }}" {{ $activeShop && $activeShop->id === $s->id ? 'selected' : '' }}>{{ $s->name }}</option>
                    @endforeach
                </select>
            </form>
            @if($activeShop)
                <form method="POST" action="{{ route('admin.activeShop.clear') }}">
                    @csrf
                    @method('DELETE')
                    <button type="submit" class="btn shop-view-all-btn">View all shops</button>
                </form>
            @endif
        </div>
    </div>
@endif

<div>

    @include('pages.products._index_styles_2')

    @if(session('success'))
        <div class="alert alert-success">{{ session('success') }}</div>
    @endif

    @if(session('error'))
        <div class="alert alert-danger">{{ session('error') }}</div>
    @endif


    <!-- PAGE HEADER -->
    <div class="d-flex justify-content-end align-items-center flex-wrap gap-2 mb-3" style="margin-top: 20px;">
        <div class="d-flex gap-2 flex-wrap">
            <a href="{{ url()->previous() }}" class="btn btn-outline-secondary">
                <i class="bi bi-arrow-left"></i> Back
            </a>
            <button type="button" class="btn btn-outline-warning" data-bs-toggle="modal" data-bs-target="#uploadExcelModal">
              <i class="bi bi-file-earmark-excel"></i> Upload Excel
            </button>
            <a href="{{ route('products.export.excel', $productFilter !== 'all' ? ['filter' => $productFilter] : []) }}" class="btn btn-outline-success">
                <i class="bi bi-file-earmark-spreadsheet"></i> Export Excel
            </a>
            <a href="{{ route('products.export.pdf', $productFilter !== 'all' ? ['filter' => $productFilter] : []) }}" class="btn btn-outline-danger">
                <i class="bi bi-file-earmark-pdf"></i> Export PDF
            </a>
            <a href="{{ route('categories.index') }}" class="btn btn-outline-secondary">
                <i class="bi bi-tags"></i> Categories
            </a>
            <a href="{{ route('brands.index') }}" class="btn btn-outline-secondary">
                <i class="bi bi-award"></i> Brand
            </a>
            <a href="{{ route('units.index') }}" class="btn btn-outline-secondary">
                <i class="bi bi-rulers"></i> Unit of Measure
            </a>
            <a href="{{ route('products.create') }}" class="btn btn-primary">
                <i class="bi bi-plus-lg"></i> Add Product
            </a>
        </div>
    </div>

    <!-- Upload Excel Modal -->
<div class="modal fade" id="uploadExcelModal" tabindex="-1" aria-labelledby="uploadExcelModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <form action="{{ route('products.import.excel') }}" method="POST" enctype="multipart/form-data">
        @csrf
        <div class="modal-content border-0 shadow-lg rounded-4">
            <div class="modal-header border-0 pb-0">
                <h5 class="modal-title fw-bold" id="uploadExcelModalLabel"><i class="bi bi-file-earmark-excel me-2 text-success"></i>Upload Products Excel</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <p class="text-muted">You can <a href="{{ route('products.download.template') }}">download the sample Excel format</a> to fill in product data.</p>
                <p class="text-muted small mb-0">
                    <i class="bi bi-info-circle"></i> A product whose barcode (or name) is already in the shop is <strong>updated</strong>, not added again,
                    so importing the same file twice is safe. Empty cells keep the product's current value; Quantity sets the stock count.
                </p>

                @if($globalMode)
                <div class="mb-3">
                    <label for="import_shop_id" class="form-label fw-semibold">Import into shop <span class="text-danger">*</span></label>
                    <select name="shop_id" id="import_shop_id" class="form-select" required>
                        <option value="">Select Shop</option>
                        @foreach($shops as $shop)
                            <option value="{{ $shop->id }}">{{ $shop->name }}</option>
                        @endforeach
                    </select>
                </div>
                @endif

                <div class="mb-3">
                    <label for="excel_file" class="form-label fw-semibold">Choose Excel file</label>
                    <input type="file" name="excel_file" id="excel_file" class="form-control" required>
                </div>
            </div>
            <div class="modal-footer border-0 pt-0">
                <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                <button type="submit" class="btn btn-success">Upload</button>
            </div>
        </div>
    </form>
  </div>
</div>






    @if($globalMode)
    <!-- Bulk Shop Assignment -->
    <form id="bulkAssignForm" action="{{ route('products.bulkAssignShop') }}" method="POST"
          class="border rounded-3 p-3 mb-3 bg-light d-flex flex-wrap align-items-end gap-2">
        @csrf
        <input type="hidden" name="assign_all_unassigned" id="assign_all_unassigned" value="0">

        <div>
            <label class="form-label fw-semibold mb-1">Assign to shop</label>
            <select name="shop_id" id="bulk_shop_id" class="form-select" required style="min-width: 220px;">
                <option value="">Select Shop</option>
                @foreach($shops as $shop)
                    <option value="{{ $shop->id }}">{{ $shop->name }}</option>
                @endforeach
            </select>
        </div>

        <button type="button" id="assignSelectedBtn" class="btn btn-primary">
            <i class="bi bi-check2-square"></i> Assign Selected (<span id="selectedCount">0</span>)
        </button>

        <button type="button" id="assignAllUnassignedBtn" class="btn btn-outline-warning">
            <i class="bi bi-exclamation-triangle"></i> Assign ALL Unassigned Products
        </button>
    </form>
    @endif

    <!-- START: ecommerce/product-list -->
    <section class="card products-page-card w-100">
        <!-- Card Header -->
        <div class="card-header d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div class="d-flex align-items-center gap-2">
                <span class="fw-bold fs-5"><i class="bi bi-box-seam me-2 text-primary"></i>{{ $productFilter === 'all' ? 'Product List' : $productPageTitle }}</span>
                @if($productFilter !== 'all')
                    <span class="badge rounded-pill bg-primary-subtle text-primary">
                        {{ ['in_stock' => 'In Stock', 'expired' => 'Expired', 'out_of_stock' => 'Out of Stock', 'running_out' => 'Running Out', 'expiring' => 'Expiring'][$productFilter] ?? 'Filtered' }}
                    </span>
                @endif
            </div>
            <form method="GET" action="{{ route('products.index') }}" id="productSearchForm" class="product-search-form">
                @if($productFilter !== 'all')
                    <input type="hidden" name="filter" value="{{ $productFilter }}">
                @endif
                <div class="input-group input-group-sm">
                    <span class="input-group-text bg-white"><i class="bi bi-search text-muted"></i></span>
                    <input type="search" name="q" value="{{ request('q') }}" id="productSearchInput" class="form-control"
                           placeholder="Search name or barcode" aria-label="Search products by name or barcode" autocomplete="off">
                    @if(request('q'))
                        <a href="{{ route('products.index', $productFilter !== 'all' ? ['filter' => $productFilter] : []) }}" class="btn btn-outline-secondary" aria-label="Clear search" title="Clear search"><i class="bi bi-x-lg"></i></a>
                    @endif
                </div>
            </form>
        </div>

        <!-- Card Body -->
        <div class="card-body p-0">
            <!-- Table -->
            <div class="table-responsive">
           <table class="table table-bordered table-hover align-middle mb-0" id="productTable" style="width: 100%;">
                <thead>
                    <tr>
                        @if($globalMode)
                        <th><input type="checkbox" id="selectAllProducts"></th>
                        @endif
                        <th>Img</th>
                        <th>Product</th>
                        @if($globalMode)
                        <th>Shop</th>
                        @endif
                        <th class="text-center">Qty</th>
                        <th class="text-center">Unit</th>
                        <th class="text-end">Purchase Price</th>
                        <th class="text-end">Retail Price</th>
                        <th class="text-end">Wholesale Price</th>
                        <th class="text-center">Expire Date</th>
                        <th class="text-center">Action</th>
                    </tr>
                </thead>
              <tbody>
    @foreach($products as $product)
    <tr data-id="{{ $product->id }}">
        @if($globalMode)
        <td><input type="checkbox" class="product-checkbox" value="{{ $product->id }}"></td>
        @endif
        <td data-col="image">
            @if($product->image)
                <img src="{{ asset('storage/' . $product->image) }}" alt="Product Image">
            @else
                <img src="https://via.placeholder.com/50" alt="No Image">
            @endif
        </td>
        <td class="fw-semibold" data-col="name">
            {{ $product->name }}
            @if($product->barcode)<small class="d-block text-muted fw-normal">{{ $product->barcode }}</small>@endif
        </td>
        @if($globalMode)
        <td>
            @if($product->shop)
                {{ $product->shop->name }}
            @else
                <span class="badge bg-warning text-dark">Unassigned</span>
            @endif
        </td>
        @endif
        <td class="text-center" data-col="quantity">{{ $product->quantity ?? 0 }}</td>
        <td class="text-center" data-col="unit_name">{{ $product->unit ? $product->unit->name : '-' }}</td>
        <td class="text-end" data-col="purchase_price">{{ $product->purchase_price ? number_format($product->purchase_price) : '-' }}</td>
        <td class="text-end" data-col="selling_price">{{ $product->selling_price ? number_format($product->selling_price) : '-' }}</td>
        <td class="text-end" data-col="wholesale_price">{{ $product->wholesale_price ? number_format($product->wholesale_price) : '-' }}</td>
        <td class="text-center" data-col="expire_date">{{ $product->expire_date ? \Carbon\Carbon::parse($product->expire_date)->format('Y-m-d') : '-' }}</td>
        <td class="text-center">
            <div class="d-inline-flex gap-1">
               <button type="button" class="btn btn-outline-primary btn-sm rounded-circle edit-product-btn"
        style="width:34px;height:34px;padding:0" title="Edit product" aria-label="Edit {{ $product->name }}"
        data-id="{{ $product->id }}"
        data-name="{{ $product->name }}"
        data-barcode="{{ $product->barcode }}"
        data-brand="{{ $product->brand }}"
        data-category="{{ $product->category_id }}"
        data-shop="{{ $product->shop_id }}"
        data-unit="{{ $product->unit_id }}"
        data-quantity="{{ $product->quantity }}"
        data-purchase="{{ $product->purchase_price }}"
        data-selling="{{ $product->selling_price }}"
        data-wholesale="{{ $product->wholesale_price }}"
        data-expire="{{ $product->expire_date }}"
        data-image="{{ $product->image ? asset('storage/'.$product->image) : '' }}">
    <i class="bi bi-pencil-square"></i>
</button>
                <form action="{{ route('products.destroy', $product->id) }}" method="POST" style="display:inline-block;">
            @csrf
            @method('DELETE')
            <button type="button" class="btn btn-outline-danger btn-sm rounded-circle btn-delete"
                    style="width:34px;height:34px;padding:0" title="Delete product" aria-label="Delete {{ $product->name }}" data-id="{{ $product->id }}">
                <i class="bi bi-trash3"></i>
            </button>
        </form>
            </div>
        </td>
    </tr>
    @endforeach
</tbody>

            </table>
            </div>

        </div> <!-- /card-body -->
    </section>
    <!-- END: ecommerce/product-list -->

        @include('pages.products._index_scripts')




</div>

<!-- Edit Product Modal -->
<div class="modal fade" id="editProductModal" tabindex="-1" aria-labelledby="editProductModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
    <form id="editProductForm" method="POST" enctype="multipart/form-data">
      @csrf
      @method('PUT')
      <div class="modal-content border-0 shadow-lg rounded-4">
        <div class="modal-header border-0 pb-0">
          <h5 class="modal-title fw-bold" id="editProductModalLabel"><i class="bi bi-pencil-square me-2 text-primary"></i>Edit Product</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body">
          <div class="row g-2">
            <!-- Name -->
            <div class="col-lg-4 col-md-6">
              <label for="edit_name" class="form-label">Name <span class="text-danger">*</span></label>
              <input type="text" class="form-control" id="edit_name" name="name" required>
            </div>

            <!-- Barcode -->
            <div class="col-lg-4 col-md-6">
              <label for="edit_barcode" class="form-label">Barcode <span class="text-muted">(optional)</span></label>
              <input type="text" class="form-control" id="edit_barcode" name="barcode" placeholder="Scan barcode"
                     onkeydown="if (event.key === 'Enter') event.preventDefault();">
            </div>

            <!-- Brand -->
            <div class="col-lg-4 col-md-6">
              <label for="edit_brand" class="form-label">Brand</label>
              <select class="form-select" id="edit_brand" name="brand">
                <option value="">-- select brand --</option>
                @foreach(\App\Models\Brand::orderBy('name')->pluck('name') as $brandName)
                  <option value="{{ $brandName }}">{{ $brandName }}</option>
                @endforeach
              </select>
            </div>

            <!-- Category -->
            <div class="col-lg-4 col-md-6">
              <label class="form-label">Category</label>
              <select class="form-select" id="edit_category_id" name="category_id">
                <option value="">Select Category</option>
                @foreach($categories as $category)
                  <option value="{{ $category->id }}">{{ $category->name }}</option>
                @endforeach
              </select>
            </div>

            @if($globalMode)
            <!-- Shop -->
            <div class="col-lg-4 col-md-6">
              <label class="form-label">Shop <span class="text-danger">*</span></label>
              <select class="form-select" id="edit_shop_id" name="shop_id" required>
                <option value="">Select Shop</option>
                @foreach($shops as $shop)
                  <option value="{{ $shop->id }}">{{ $shop->name }}</option>
                @endforeach
              </select>
            </div>
            @endif

            <!-- Unit -->
            <div class="col-lg-4 col-md-6">
              <label class="form-label">Unit <span class="text-danger">*</span></label>
              <select class="form-select" id="edit_unit_id" name="unit_id" required>
                <option value="">Select Unit</option>
                @foreach($units as $unit)
                  <option value="{{ $unit->id }}">{{ $unit->name }} ({{ $unit->short_name }})</option>
                @endforeach
              </select>
            </div>

            <!-- Quantity -->
            <div class="col-lg-4 col-md-6">
              <label for="edit_quantity" class="form-label">Quantity</label>
              <input type="number" class="form-control" id="edit_quantity" name="quantity" min="0">
            </div>

            <!-- Purchase Price -->
            <div class="col-lg-4 col-md-6">
              <label for="edit_purchase_price" class="form-label">Purchase Price</label>
              <input type="number" class="form-control" id="edit_purchase_price" name="purchase_price" min="0">
            </div>

            <!-- Selling Price -->
            <div class="col-lg-4 col-md-6">
              <label for="edit_selling_price" class="form-label">Retail Selling Price</label>
              <input type="number" class="form-control" id="edit_selling_price" name="selling_price" min="0">
            </div>

            <!-- Wholesale Price -->
            <div class="col-lg-4 col-md-6">
              <label for="edit_wholesale_price" class="form-label">Wholesale Selling Price</label>
              <input type="number" class="form-control" id="edit_wholesale_price" name="wholesale_price" min="0">
            </div>

            <!-- Expire Date -->
            <div class="col-lg-4 col-md-6">
              <label for="edit_expire_date" class="form-label">Expire Date</label>
              <input type="date" class="form-control" id="edit_expire_date" name="expire_date">
            </div>

            <!-- Image Upload -->
            <div class="col-md-12">
              <label for="edit_image" class="form-label">Product Image</label>
              <input type="file" class="form-control" id="edit_image" name="image" accept="image/*">
              <img id="edit_image_preview" src="#" alt="Preview Image" style="display:none; max-height:100px; margin-top:10px;">
            </div>
          </div>
        </div>
        <div class="modal-footer border-0 pt-0">
          <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
          <button type="submit" class="btn btn-primary">Update Product</button>
        </div>
      </div>
    </form>
  </div>

@include('pages.products._index_scripts_2')


</div>




<style>
#productTable .btn-group button {
    margin-right: 5px;
}
</style>
