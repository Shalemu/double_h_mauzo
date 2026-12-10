@push('styles')
<style>
.je .je-filter { background: var(--coa-card); border: 1px solid var(--coa-border); border-radius: var(--coa-radius); padding: 14px 16px; }
.je .je-filter .form-label { font-size: 11.5px; font-weight: 700; letter-spacing: .05em; text-transform: uppercase; color: var(--coa-muted); margin-bottom: 4px; }
.je .je-filter .form-control, .je .je-filter .form-select, .je .je-filter .btn { height: 42px; border-radius: 10px; }
.je .je-tag { display: inline-flex; align-items: center; gap: 5px; font-size: 12px; font-weight: 600; padding: 3px 10px; border-radius: 999px; white-space: nowrap; }
.je .je-tag.manual { background: rgba(37, 99, 235, .1); color: #1d4ed8; }
.je .je-tag.auto { background: rgba(131, 22, 25, .08); color: var(--coa-brand); }
.je .je-tag.reversal { background: rgba(245, 158, 11, .14); color: #b45309; }
.je .je-num { font-weight: 700; color: var(--bs-body-color); text-decoration: none; white-space: nowrap; }
.je .je-num:hover { color: var(--coa-brand); }
.je .je-sub { font-size: 12.5px; color: var(--coa-muted); }
.je .je-row { cursor: pointer; }
.je .je-row:hover { background: var(--bs-tertiary-bg); }
.je .je-row.is-reversed td { color: var(--coa-muted); }
.je .je-row.is-reversed .je-amount { text-decoration: line-through; }
.je .je-amount { font-weight: 700; white-space: nowrap; font-variant-numeric: tabular-nums; }
.je .je-lines td, .je .je-lines th { vertical-align: middle; }
.je .je-lines .form-control, .je .je-lines .form-select { border-radius: 10px; min-height: 42px; }
.je .je-lines input[type=number] { font-variant-numeric: tabular-nums; }
.je .je-lines tfoot td { border-bottom: 0; font-variant-numeric: tabular-nums; }
.je .je-total { font-size: 17px; font-weight: 800; }
.je .je-balance { display: inline-flex; align-items: center; gap: 6px; font-weight: 700; font-size: 13px; padding: 6px 14px; border-radius: 999px; }
.je .je-balance.ok { background: rgba(22, 163, 74, .12); color: #15803d; }
.je .je-balance.bad { background: rgba(220, 38, 38, .09); color: #b91c1c; }
.je .je-balance.idle { background: var(--bs-secondary-bg); color: var(--coa-muted); }
.je .je-fact { background: var(--coa-card); border: 1px solid var(--coa-border); border-radius: var(--coa-radius); padding: 14px 18px; height: 100%; }
.je .je-fact .k { font-size: 11.5px; font-weight: 700; letter-spacing: .05em; text-transform: uppercase; color: var(--coa-muted); }
.je .je-fact .v { font-weight: 700; margin-top: 3px; word-break: break-word; }
.je .je-note { display: flex; gap: 12px; align-items: flex-start; padding: 12px 16px; border-radius: 12px; border: 1px solid; font-size: 13.5px; }
.je .je-note.warn { background: rgba(245, 158, 11, .08); border-color: rgba(245, 158, 11, .35); color: #92400e; }
.je .je-note.info { background: rgba(37, 99, 235, .06); border-color: rgba(37, 99, 235, .25); color: #1e40af; }
.je .je-note a { color: inherit; font-weight: 700; }
.je .je-dr { color: #15803d; }
.je .je-cr { color: #b91c1c; }
.je .je-pager .pagination { margin: 0; }
.je .btn { border-radius: 10px; font-weight: 600; }
.min-w-0 { min-width: 0; }
</style>
@endpush
