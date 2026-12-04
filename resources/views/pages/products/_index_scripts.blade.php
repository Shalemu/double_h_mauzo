<script>
$(document).ready(function() {
$('#productTable').DataTable({
    "paging": true,            // Enable pagination
    "lengthChange": false,     // Keep the table controls compact; pagination remains available.
    "pageLength": 10,          // Default rows per page
    "searching": false,        // The database search above handles name and barcode across the full result set.
    "ordering": true,          // Enable sorting
    "info": true,              // Show "Showing 1 to X of Y entries"
    "autoWidth": false,
    "responsive": true         // Make table responsive
});

const productSearchInput = document.getElementById('productSearchInput');
const productSearchForm = document.getElementById('productSearchForm');
if (productSearchInput && productSearchForm) {
    let searchTimer;
    const restoreSearchFocus = sessionStorage.getItem('productSearchFocus') === '1';
    if (restoreSearchFocus) {
        const cursor = Number(sessionStorage.getItem('productSearchCursor') || productSearchInput.value.length);
        sessionStorage.removeItem('productSearchFocus');
        sessionStorage.removeItem('productSearchCursor');
        productSearchInput.focus();
        productSearchInput.setSelectionRange(cursor, cursor);
    }
    productSearchInput.addEventListener('input', function() {
        clearTimeout(searchTimer);
        searchTimer = setTimeout(() => {
            sessionStorage.setItem('productSearchFocus', '1');
            sessionStorage.setItem('productSearchCursor', productSearchInput.selectionStart);
            productSearchForm.requestSubmit();
        }, 450);
    });
}
});

@if($globalMode)
document.addEventListener('DOMContentLoaded', function() {
const selectAll = document.getElementById('selectAllProducts');
const selectedCountEl = document.getElementById('selectedCount');
const bulkForm = document.getElementById('bulkAssignForm');
const bulkShopSelect = document.getElementById('bulk_shop_id');
const assignAllFlag = document.getElementById('assign_all_unassigned');

function checkboxes() {
    return document.querySelectorAll('.product-checkbox');
}

function updateSelectedCount() {
    const checked = document.querySelectorAll('.product-checkbox:checked').length;
    if (selectedCountEl) selectedCountEl.textContent = checked;
}

if (selectAll) {
    selectAll.addEventListener('change', function() {
        checkboxes().forEach(cb => cb.checked = selectAll.checked);
        updateSelectedCount();
    });
}

document.addEventListener('change', function(e) {
    if (e.target.classList.contains('product-checkbox')) {
        updateSelectedCount();
    }
});

const assignSelectedBtn = document.getElementById('assignSelectedBtn');
if (assignSelectedBtn) {
    assignSelectedBtn.addEventListener('click', async function() {
        const selectedIds = Array.from(document.querySelectorAll('.product-checkbox:checked')).map(cb => cb.value);

        if (!bulkShopSelect.value) {
            notify('warning', 'Choose a shop', 'Please select a shop first.');
            return;
        }
        if (selectedIds.length === 0) {
            notify('warning', 'Nothing selected', 'Please select at least one product.');
            return;
        }
        if (!(await confirmDialog(`Assign ${selectedIds.length} selected product(s) to this shop?`))) {
            return;
        }

        // Clear any previous hidden id inputs, then add the current selection
        bulkForm.querySelectorAll('input[name="product_ids[]"]').forEach(el => el.remove());
        selectedIds.forEach(id => {
            const input = document.createElement('input');
            input.type = 'hidden';
            input.name = 'product_ids[]';
            input.value = id;
            bulkForm.appendChild(input);
        });

        assignAllFlag.value = '0';
        bulkForm.submit();
    });
}

const assignAllUnassignedBtn = document.getElementById('assignAllUnassignedBtn');
if (assignAllUnassignedBtn) {
    assignAllUnassignedBtn.addEventListener('click', async function() {
        if (!bulkShopSelect.value) {
            notify('warning', 'Choose a shop', 'Please select a shop first.');
            return;
        }
        if (!(await confirmDialog('This will assign EVERY unassigned product (across the whole system) to this shop. Continue?'))) {
            return;
        }

        bulkForm.querySelectorAll('input[name="product_ids[]"]').forEach(el => el.remove());
        assignAllFlag.value = '1';
        bulkForm.submit();
    });
}
});
@endif


document.addEventListener('DOMContentLoaded', function() {
const deleteButtons = document.querySelectorAll('.btn-delete');

deleteButtons.forEach(button => {
button.addEventListener('click', function() {
    const productId = this.dataset.id;

    Swal.fire({
        title: 'Are you sure?',
        text: "This product will be moved to trash!",
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#d33',
        cancelButtonColor: '#3085d6',
        confirmButtonText: 'Yes, move to trash!',
        cancelButtonText: 'Cancel'
    }).then((result) => {
        if (result.isConfirmed) {
            fetch(`/products/${productId}`, {
                method: 'DELETE',
                headers: {
                    'X-CSRF-TOKEN': '{{ csrf_token() }}',
                    'Accept': 'application/json',
                }
            })
            .then(response => response.json())
            .then(data => {
                if(data.success){
                    Swal.fire(
                        'Moved!',
                        data.success,
                        'success'
                    );

                    // Remove the row from table
                    const row = button.closest('tr');
                    if(row){
                        row.remove();
                    }
                } else if(data.error) {
                    Swal.fire('Error', data.error, 'error');
                }
            })
            .catch(error => {
                console.error('Error:', error);
                Swal.fire('Error', 'Something went wrong!', 'error');
            });
        }
    });
});
});
});
</script>
