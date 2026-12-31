<script>
const statusButtons = document.querySelectorAll('.btn-group [data-status]');
const statusTables = document.querySelectorAll('.status-table[data-status]');
const validStatuses = ['running', 'expiring', 'finished', 'expired', 'disposed'];
const requestedStatus = new URLSearchParams(window.location.search).get('status');
const initialStatus = validStatuses.includes(requestedStatus) ? requestedStatus : 'running';

function showStatus(status) {
    statusButtons.forEach(btn => btn.classList.toggle('active', btn.dataset.status === status));
    statusTables.forEach(table => table.classList.toggle('d-none', table.dataset.status !== status));
    statusTables.forEach(table => {
        const tableStatus = table.dataset.status;
        table.querySelectorAll('.pagination a').forEach(link => {
            const url = new URL(link.href, window.location.href);
            url.searchParams.set('status', tableStatus);
            link.href = url.toString();
        });
    });
}

showStatus(initialStatus);

statusButtons.forEach(button => {
    button.addEventListener('click', function () {
        const status = this.dataset.status;
        const url = new URL(window.location.href);
        url.searchParams.set('status', status);
        window.history.replaceState({}, '', url);
        showStatus(status);
    });
});

</script>
