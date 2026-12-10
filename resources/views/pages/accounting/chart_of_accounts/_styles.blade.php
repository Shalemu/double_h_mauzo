{{-- Shared look for the Chart of Accounts pages (list + forms). Works in light and dark theme. --}}
@push('styles')
<style>
.coa {
    --coa-brand: #831619;
    --coa-brand-dark: #6b1215;
    --coa-ink: #1e293b;
    --coa-radius: 14px;
    --coa-border: var(--bs-border-color);
    --coa-card: var(--bs-body-bg);
    --coa-muted: var(--bs-secondary-color);
    font-variant-numeric: tabular-nums;
}

/* ---------- Hero ---------- */
/* Outlined card: page background, thin border, brand accent on the left. */
.coa-hero {
    position: relative; overflow: hidden; border-radius: var(--coa-radius);
    background: transparent; border: 1px solid var(--coa-border); border-left: 4px solid var(--coa-brand);
    padding: 22px 26px; margin-bottom: 22px;
}
/* Plain outline: no coloured stroke on the left. */
.coa-hero.plain { border-left: 1px solid var(--coa-border); }
.coa-hero .eyebrow { font-size: 11.5px; font-weight: 700; letter-spacing: .12em; text-transform: uppercase; color: var(--coa-brand); }
html[data-bs-theme="dark"] .coa-hero .eyebrow { color: #f87171; }
.coa-hero h2 { font-size: 26px; font-weight: 700; margin: 4px 0 6px; color: var(--bs-body-color); }
.coa-hero p { color: var(--coa-muted); margin: 0; max-width: 640px; }
.coa-hero .btn { font-weight: 600; border-radius: 10px; padding: 9px 16px; }
.coa-hero .btn-hero { background: var(--coa-brand); color: #fff; border: 1px solid var(--coa-brand); }
.coa-hero .btn-hero:hover { background: var(--coa-brand-dark); border-color: var(--coa-brand-dark); color: #fff; }
.coa-hero .btn-hero-ghost { background: transparent; color: var(--coa-brand); border: 1px solid var(--coa-brand); }
.coa-hero .btn-hero-ghost:hover { background: var(--coa-brand); color: #fff; }
html[data-bs-theme="dark"] .coa-hero .btn-hero-ghost { color: #f87171; border-color: #f87171; }
html[data-bs-theme="dark"] .coa-hero .btn-hero-ghost:hover { background: #f87171; color: #1e293b; }

/* ---------- Stat cards ---------- */
.coa-stat {
    background: var(--coa-card); border: 1px solid var(--coa-border); border-radius: var(--coa-radius);
    padding: 16px 18px; display: flex; align-items: center; gap: 14px; height: 100%;
    transition: transform .15s, box-shadow .15s;
}
.coa-stat:hover { transform: translateY(-2px); box-shadow: 0 8px 22px rgba(15, 23, 42, .08); }
.coa-stat .icon { width: 44px; height: 44px; border-radius: 12px; display: flex; align-items: center; justify-content: center; font-size: 20px; flex-shrink: 0; }
.coa-stat .label { font-size: 12px; font-weight: 600; letter-spacing: .04em; text-transform: uppercase; color: var(--coa-muted); }
.coa-stat .value { font-size: 24px; font-weight: 700; line-height: 1.1; }

/* ---------- Category chips (jump to a category) ---------- */
.coa-chips { display: flex; flex-wrap: wrap; gap: 8px; }
.coa-chip {
    display: inline-flex; align-items: center; gap: 8px; padding: 7px 14px; border-radius: 999px;
    border: 1px solid var(--coa-border); background: var(--coa-card); color: inherit; font-weight: 600; font-size: 13.5px;
    text-decoration: none; transition: border-color .15s, background .15s;
}
.coa-chip:hover { border-color: var(--chip-color); background: var(--chip-soft); color: inherit; }
.coa-chip .dot { width: 9px; height: 9px; border-radius: 50%; background: var(--chip-color); }
.coa-chip .count { font-size: 12px; color: var(--coa-muted); font-weight: 600; }

/* ---------- Tabs ---------- */
.coa-tabs { border-bottom: 1px solid var(--coa-border); gap: 26px; }
.coa-tabs .nav-link { border: 0; border-bottom: 2px solid transparent; padding: 10px 0; color: var(--coa-muted); font-weight: 600; border-radius: 0; background: none; }
.coa-tabs .nav-link.active, .coa-tabs .nav-link:hover { color: var(--coa-brand); border-bottom-color: var(--coa-brand); }
html[data-bs-theme="dark"] .coa-tabs .nav-link.active { color: #f87171; border-bottom-color: #f87171; }
.coa-tabs .badge-count { font-size: 11.5px; padding: 2px 8px; border-radius: 999px; background: var(--bs-secondary-bg); margin-left: 4px; color: var(--coa-muted); }

/* ---------- Toolbar ---------- */
.coa-toolbar { background: var(--coa-card); border: 1px solid var(--coa-border); border-radius: var(--coa-radius); padding: 12px; }
.coa-search { position: relative; }
.coa-search i { position: absolute; left: 14px; top: 50%; transform: translateY(-50%); color: var(--coa-muted); }
.coa-search input { padding-left: 40px; height: 42px; border-radius: 10px; }
.coa-search kbd { position: absolute; right: 10px; top: 50%; transform: translateY(-50%); font-size: 11px; background: var(--bs-secondary-bg); color: var(--coa-muted); border: 1px solid var(--coa-border); }
.coa-seg { display: inline-flex; background: var(--bs-secondary-bg); border-radius: 10px; padding: 3px; }
.coa-seg button { border: 0; background: none; padding: 7px 13px; border-radius: 8px; font-weight: 600; font-size: 13px; color: var(--coa-muted); }
.coa-seg button.active { background: var(--coa-card); color: var(--bs-body-color); box-shadow: 0 1px 3px rgba(15, 23, 42, .12); }
.coa-btn-soft { border: 1px solid var(--coa-border); background: var(--coa-card); border-radius: 10px; font-weight: 600; font-size: 13px; padding: 8px 12px; color: var(--bs-body-color); }
.coa-btn-soft:hover { border-color: var(--coa-brand); color: var(--coa-brand); }

/* ---------- Category card ---------- */
.coa-category {
    background: var(--coa-card); border: 1px solid var(--coa-border); border-radius: var(--coa-radius);
    overflow: hidden; margin-bottom: 18px; scroll-margin-top: 90px;
}
.coa-category-head { display: flex; align-items: center; gap: 14px; padding: 16px 20px; cursor: pointer; user-select: none; }
.coa-category:not(.is-collapsed) .coa-category-head { border-bottom: 1px solid var(--coa-border); }
.coa-category .cat-icon { width: 46px; height: 46px; border-radius: 12px; display: flex; align-items: center; justify-content: center; font-size: 21px; background: var(--cat-soft); color: var(--cat-color); flex-shrink: 0; }
.coa-category .cat-code { font-size: 12px; font-weight: 700; color: var(--cat-color); background: var(--cat-soft); padding: 2px 8px; border-radius: 6px; }
.coa-category .cat-name { font-size: 17px; font-weight: 700; }
.coa-category .cat-meta { font-size: 13px; color: var(--coa-muted); }
.coa-category.is-collapsed .coa-category-body { display: none; }
.coa-chevron { transition: transform .2s; color: var(--coa-muted); }
.is-collapsed > .coa-category-head .coa-chevron, tr.is-collapsed .coa-chevron { transform: rotate(-90deg); }
.coa-pill { display: inline-flex; align-items: center; gap: 5px; font-size: 12px; font-weight: 600; padding: 3px 10px; border-radius: 999px; background: var(--bs-secondary-bg); color: var(--coa-muted); }
.coa-pill.debit { background: rgba(37, 99, 235, .1); color: #2563eb; }
.coa-pill.credit { background: rgba(5, 150, 105, .1); color: #059669; }

/* ---------- Tree table ---------- */
.coa-table { margin: 0; }
.coa-table thead th { font-size: 11.5px; font-weight: 700; letter-spacing: .06em; text-transform: uppercase; color: var(--coa-muted); background: var(--bs-tertiary-bg); border-bottom: 1px solid var(--coa-border); padding: 10px 12px; white-space: nowrap; }
.coa-table td { padding: 11px 12px; border-color: var(--coa-border); vertical-align: middle; }
.coa-table tbody tr:last-child td { border-bottom: 0; }
/* Parent rows: tinted, strongest at the top level and lighter deeper down. */
.coa-table tr.coa-parent { cursor: pointer; background: color-mix(in srgb, var(--cat-soft) 70%, transparent); }
.coa-table tr.coa-parent:not(.coa-depth-0) { background: color-mix(in srgb, var(--cat-soft) 30%, transparent); }
.coa-table tr.coa-parent:hover { background: var(--cat-soft); }
.coa-table tr.coa-child:hover { background: var(--bs-tertiary-bg); }
.coa-indent { display: inline-block; width: calc(var(--depth, 0) * 22px); }
.coa-code { font-weight: 700; color: var(--cat-color); }
.coa-child .coa-code { font-weight: 600; color: var(--coa-muted); }
.coa-folder { color: var(--cat-color); }
.coa-branch { display: inline-block; width: 14px; height: 12px; margin-right: 8px; border-left: 2px solid var(--coa-border); border-bottom: 2px solid var(--coa-border); border-bottom-left-radius: 6px; transform: translateY(-4px); }
.coa-desc { font-size: 12.5px; color: var(--coa-muted); margin-top: 2px; padding-left: calc(var(--depth, 0) * 22px + 22px); }
.coa-tag { display: inline-flex; align-items: center; gap: 4px; font-size: 11px; font-weight: 700; padding: 2px 8px; border-radius: 6px; letter-spacing: .02em; }
.coa-tag.system { background: rgba(131, 22, 25, .09); color: var(--coa-brand); }
html[data-bs-theme="dark"] .coa-tag.system { color: #f87171; background: rgba(248, 113, 113, .14); }
.coa-tag.default { background: var(--bs-secondary-bg); color: var(--coa-muted); }
.coa-status { display: inline-flex; align-items: center; gap: 6px; font-size: 13px; font-weight: 500; }
.coa-status .dot { width: 7px; height: 7px; border-radius: 50%; background: #94a3b8; }
.coa-status.on .dot { background: #16a34a; box-shadow: 0 0 0 3px rgba(22, 163, 74, .15); }
.coa-status:not(.on) { color: var(--coa-muted); }
.coa-actions { white-space: nowrap; text-align: right; }
.coa-icon-btn { width: 32px; height: 32px; border-radius: 8px; display: inline-flex; align-items: center; justify-content: center; border: 1px solid transparent; background: none; color: var(--coa-muted); }
.coa-icon-btn:hover { border-color: var(--coa-border); color: var(--coa-brand); background: var(--coa-card); }
.coa-icon-btn.danger:hover { color: #dc2626; }
.coa-add-btn { font-size: 12.5px; font-weight: 600; border-radius: 8px; padding: 4px 10px; border: 1px dashed var(--cat-color); color: var(--cat-color); background: transparent; text-decoration: none; }
.coa-add-btn:hover { background: var(--cat-soft); color: var(--cat-color); }
.coa-empty { padding: 26px 20px; text-align: center; color: var(--coa-muted); }
.coa-empty i { font-size: 28px; display: block; margin-bottom: 6px; opacity: .6; }
.coa-hidden { display: none !important; }
mark.coa-hit { padding: 0 2px; border-radius: 3px; background: #fde68a; color: inherit; }

/* ---------- Forms ---------- */
.coa-section { background: var(--coa-card); border: 1px solid var(--coa-border); border-radius: var(--coa-radius); margin-bottom: 18px; overflow: hidden; }
.coa-section-head { display: flex; align-items: center; gap: 14px; padding: 16px 22px; border-bottom: 1px solid var(--coa-border); }
.coa-section-head .icon { width: 40px; height: 40px; border-radius: 11px; display: flex; align-items: center; justify-content: center; font-size: 18px; flex-shrink: 0; }
.coa-section-head h6 { margin: 0; font-weight: 700; font-size: 15.5px; }
.coa-section-head p { margin: 0; font-size: 13px; color: var(--coa-muted); }
.coa-section-body { padding: 20px 22px; }
.coa-section .form-label { font-weight: 600; font-size: 13.5px; }
.coa-section .form-control, .coa-section .form-select { border-radius: 10px; min-height: 42px; }
.coa-choice { display: block; border: 1.5px solid var(--coa-border); border-radius: 12px; padding: 14px 16px; cursor: pointer; height: 100%; transition: border-color .15s, background .15s; }
.coa-choice:hover { border-color: #94a3b8; }
.coa-choice input { display: none; }
.coa-choice .title { font-weight: 700; display: flex; align-items: center; gap: 8px; }
.coa-choice .hint { font-size: 12.5px; color: var(--coa-muted); margin-top: 3px; }
.coa-choice.checked { border-color: var(--coa-brand); background: rgba(131, 22, 25, .05); }
.coa-choice.locked { opacity: .65; cursor: not-allowed; }
.coa-preview { position: sticky; top: 90px; }
.coa-preview-card { border-radius: var(--coa-radius); overflow: hidden; border: 1px solid var(--coa-border); background: var(--coa-card); }
.coa-preview-top { padding: 20px; color: #fff; background: linear-gradient(135deg, var(--pv-color, #475569), color-mix(in srgb, var(--pv-color, #475569) 60%, #0f172a)); }
.coa-preview-top .code { font-size: 13px; font-weight: 700; opacity: .85; }
.coa-preview-top .name { font-size: 19px; font-weight: 700; margin-top: 2px; word-break: break-word; }
.coa-path { padding: 16px 20px; }
.coa-path-step { display: flex; align-items: center; gap: 10px; padding: 7px 0; font-size: 13.5px; }
.coa-path-step .ico { width: 28px; height: 28px; border-radius: 8px; display: flex; align-items: center; justify-content: center; background: var(--bs-secondary-bg); color: var(--coa-muted); flex-shrink: 0; }
.coa-path-step.current .ico { background: var(--pv-soft, rgba(71, 85, 105, .1)); color: var(--pv-color, #475569); }
.coa-path-line { margin-left: 13px; border-left: 2px dashed var(--coa-border); height: 10px; }
.coa-facts { border-top: 1px solid var(--coa-border); padding: 14px 20px; display: grid; grid-template-columns: 1fr 1fr; gap: 10px; font-size: 13px; }
.coa-facts .k { color: var(--coa-muted); font-size: 11.5px; text-transform: uppercase; letter-spacing: .05em; font-weight: 700; }
.coa-facts .v { font-weight: 600; }
.coa-form-actions { display: flex; justify-content: flex-end; gap: 10px; margin-bottom: 40px; }
.coa-form-actions .btn { border-radius: 10px; padding: 10px 22px; font-weight: 600; }
.btn-coa { background: var(--coa-brand); border-color: var(--coa-brand); color: #fff; }
.btn-coa:hover, .btn-coa:focus { background: var(--coa-brand-dark); border-color: var(--coa-brand-dark); color: #fff; }
</style>
@endpush
