---
name: office-xlsx
description: >-
  Excel workbook automation for `.xlsx` and `.xlsm`: defaults to Excel MCP (`user-excel`)
  when configured for reads, writes, discovery, and validation; falls back to openpyxl /
  pandas and LibreOffice-backed recalculation (`scripts/recalc.py`) when MCP is absent or
  bulk scripted work is clearer. Use when the user names an Excel file, asks to build or fix
  a spreadsheet, recalculate formulas, clear `#REF`/`#DIV/0!`, validate ranges, apply tables
  or charts, or turn messy `.csv`/`.tsv` into a structured workbook. Do not use when the primary
  deliverable is Word, HTML, a standalone script only, a database pipeline without an xlsx artifact,
  or Google Sheets API-only workflows.
license: MIT
compatibility: >-
  Python 3 with `openpyxl`; LibreOffice `soffice` on PATH for `scripts/recalc.py`;
  Cursor Excel MCP (`user-excel`) preferred when enabled. Windows, Linux, and macOS supported for recalc.
metadata:
  scope: global
  tier: supporting
  version: 0.5.0
  mcp-server: user-excel
---

<!-- Optimization: v0.5.0
  - Open-workbook recipe: list open (active_context) → list_tables → query_table (columns+where); map_sheet_layout/query_region for non-ListObject
  - Wide ListObject is projection, not export_worksheet_table; bulk export only for non-table grids
  - Schema inspect once per session when filepath/workbook_transport/sheet_name missing from host descriptions
  - include_routing_metadata only when transport auto/unset; skip when workbook_transport=com
  - value_mode=value for amounts/rates/margins; text only when value null but Excel shows formatted text
  - query_table where AND-only; one discriminating column; search + omit_empty for wide tables; added list_tables/query_table/map_sheet_layout/query_region to tool indexes
-->

# office-xlsx

Spreadsheet automation with **Excel MCP first** (when the host exposes it), then **formula-first** workbooks, **template-respecting** edits, and **LibreOffice recalc + error scan** for file-level verification.

**Deep detail (load on demand):** `references/excel-mcp-server.md` (**default MCP usage**), `references/output-quality.md`, `references/python-libraries.md`, `references/mcp-user-excel.md`, `references/skill-escalation.md`, `references/prior-art.md`.

---

## Workflow routing

**Default order:** (1) **Excel MCP** (`user-excel`) whenever workbook operations are appropriate and tools respond — follow **`references/excel-mcp-server.md`** (open-workbook orientation, `filepath`, transports, lifecycle, and saves); (2) **Python** (openpyxl/pandas/`scripts/`) when MCP is missing, hits routing limits, or bulk scripted work dominates; (3) **`scripts/recalc.py`** after substantive formula/structure edits on disk-backed copies.

Pick the execution layer by **batch size**, **fidelity needs**, and **repeatability** — not dogmatically by file type.

| Situation | Default layer | Why |
|-----------|---------------|-----|
| Open-workbook Q&A (catalog lookup, filtered subset, price/component register) | **Excel MCP** — `excel_list_open_workbooks` → `list_tables` → `query_table` (or `map_sheet_layout` / `query_region`) | Few round trips; project columns + filter instead of sheet walking |
| Single range read, metadata peek, one formula, one small write, COM session ops | **Excel MCP** (`user-excel`) | Lowest friction for host-accurate semantics (see **`references/excel-mcp-server.md`**) |
| Large **non-table** rectangular grid (full-grid catalog export, >50 rows) | **Bulk MCP tool** (`export_worksheet_table`) or **COM Python script** | Avoid chatty per-range MCP calls; wide **ListObjects** use `query_table` projection instead |
| Many sheets, bulk row/column ops, generated grids, repeatable transforms, CI-style checks | **Python scripts** (openpyxl + this skill’s `scripts/`) | Deterministic, diffable, fewer round trips |
| EDA, stats, joins, reshaping before any workbook design | **pandas** (then openpyxl or MCP to emit xlsx) | Tables are too large or too analytic for MCP alone |

**Golden path after structural or formula edits:** save workbook → `python scripts/recalc.py path.xlsx` → fix any `errors_found` → repeat until clean (or document accepted exceptions).

---

## MCP dependencies

- **Before first Excel MCP call (session):** If the host tool descriptions you can see already list **`filepath`**, **`workbook_transport`**, and **`sheet_name`**, do **not** fetch a separate schema per tool. One schema check per session is enough only when those three are missing from the descriptions. Full per-tool contract: [`TOOLS.md`](https://github.com/benvdbergh/excel-mcp-server/blob/main/TOOLS.md) and **`references/excel-mcp-server.md`**.
- **Server ids (SSOT):** [MCP server identity registry](https://github.com/benvdbergh/excel-mcp-server/blob/main/docs/operator/mcp-server-ids.md) — **`user-excel`** (PyPI) or **`user-excel-local`** (fork/COM); confirm in MCP settings if tools are missing.
- **Authoritative usage (read first):** `references/excel-mcp-server.md` — open-workbook orientation, `filepath` rules, **`workbook_transport`**, **`value_mode`**, table query tools, lifecycle, fallback vs Python.
- **Compact tool index:** `references/mcp-user-excel.md`.
- **Primary tools (grouped):** discovery `excel_list_open_workbooks`, `get_workbook_metadata`; tables/regions `list_tables`, `query_table`, `map_sheet_layout`, `query_region`; reads `read_data_from_excel`, `export_worksheet_table`; writes `write_data_to_excel`; formulas `apply_formula`, `validate_formula_syntax`; structure `create_workbook`, `create_worksheet`, `copy_worksheet`, …; layout `format_range`, `merge_cells`, `insert_rows`, …; analytics objects `create_table`, `create_chart`, `create_pivot_table`; checks `validate_excel_range`, `get_data_validation_info`; session `excel_open_workbook`, `excel_close_workbook`, `save_workbook`.

### Tool usage mapping (summary)

| Step | Tool / artifact | Layer |
|------|-------------------|--------|
| Discover open workbook locators (Windows/COM) | `excel_list_open_workbooks` (`detail=active_context`) | MCP |
| List native Excel tables (schema) | `list_tables` | MCP |
| Filtered / projected rows from a ListObject | `query_table` (`columns` + single-column `where`) | MCP |
| Non-table islands on a sheet | `map_sheet_layout` then `query_region` | MCP |
| Discover sheets / defined names | `get_workbook_metadata` | MCP |
| Read one rectangular block with validation context | `read_data_from_excel` (small ranges; `include_routing_metadata` only when transport is `auto`/unset) | MCP |
| Full-grid export of a **non-table** range | `export_worksheet_table` (when available) or COM script | MCP / Script |
| Patch a model with verified formula | `apply_formula` | MCP |
| Full-file formula recompute + `#REF!` scan | `scripts/recalc.py` | Script |
| Transform 10k+ rows then write model | pandas + openpyxl (or chunked MCP) | Python first |
| Overnight batch on many files | openpyxl script in repo / temp tool | Script |

---

## Core workflows

### A) Recalculate and scan for errors (mandatory after formula work)

```bash
python scripts/recalc.py workbook.xlsx [timeout_seconds]
```

Stdout is JSON: `status` (`success` | `errors_found`), `total_errors`, `error_summary`, `total_formulas`. On Windows the script invokes `soffice` directly (no `timeout` wrapper).

### B) Build or edit models

1. Preserve existing templates when editing.
2. Put assumptions in **input cells**; formulas **reference** them.
3. When **Excel MCP** is available, use it for scoped reads/writes/formulas/formatting and **open-workbook discovery** per `references/excel-mcp-server.md`; use **openpyxl** (or pandas) for large/bulk or rich template work the MCP does not cover efficiently.
4. Run **A** before hand-off.

### C) Tabular sources (.csv / .tsv)

Use pandas to **clean and analyze**, then emit `.xlsx` via `to_excel` (data) or openpyxl (models with formulas). See `references/python-libraries.md`.

---

## Dependencies

- **Python:** `openpyxl`; **pandas** recommended when analysis-first.
- **LibreOffice:** `soffice` for `scripts/recalc.py`.
- **Excel MCP:** preferred when configured; if absent or unsuitable for the task, use Python paths and tell the user.

**Degraded mode:** Without LibreOffice, still edit structure and formulas in Python/MCP, but **full-workbook recalc verification** is unavailable until `soffice` works. Without MCP, follow Python-first paths in `references/excel-mcp-server.md` fallback section.

---

## Smoke tests

```powershell
python -c "import openpyxl; print('ok')"
python scripts/recalc.py --help
python scripts/recalc.py workbook.xlsx 60
```

---

## Tool safety policy

- **Safe:** Read-only inspection; writing **new** output paths; `recalc.py` on a copy; MCP reads and validations.
- **Requires confirmation:** Overwriting production workbooks; bulk MCP mutations; destructive sheet deletes.
- **Never:** Saving workbooks with `data_only=True` in openpyxl when formulas must be preserved; silent overwrite of user masters.

---

## Examples

**Example 1 — Open workbook, filtered table:** User asks about a subset of data in the active workbook. Call `excel_list_open_workbooks(detail=active_context)`, copy `full_name` → `filepath`, `list_tables` with `workbook_transport=com`, then one `query_table` with identity + needed `columns` and a single-column `where`.

**Example 2 — MCP quick range read:** User asks what is in `Sheet1!A1:D20` of `model.xlsx`. Call `read_data_from_excel` with filepath, sheet, and cell range; summarize.

**Example 3 — Python model + verify:** User needs a 5-year P&L with scenario inputs on a dedicated sheet. Build with openpyxl (formula strings), save, then run `python scripts/recalc.py model.xlsx` and resolve any `#DIV/0!` in driver rows.

**Example 4 — Analysis then xlsx:** User has a 200 MB `.csv` for cohort stats. Use pandas for aggregation; write a **summary** sheet to `.xlsx` with `to_excel` or openpyxl; optional charts via MCP `create_chart` if the host is available.
