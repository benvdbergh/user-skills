# Excel MCP quick index (`user-excel`)

**Canonical usage, filepath rules, lifecycle tools, transport/env summary:** load **`references/excel-mcp-server.md`** first — it defines **MCP-first** execution for this skill before Python fallbacks.

## Cursor server id

**SSOT:** [MCP server identity registry](https://github.com/benvdbergh/excel-mcp-server/blob/main/docs/operator/mcp-server-ids.md) — **`user-excel`** (global PyPI) or **`user-excel-local`** (fork / COM). Confirm in the host MCP panel if calls fail.

## Tool inventory (compact)

| Area | Tools |
|------|--------|
| Session / persistence | `excel_list_open_workbooks`, `excel_open_workbook`, `excel_close_workbook`, `save_workbook` |
| Tables / regions | `list_tables`, `query_table`, `map_sheet_layout`, `query_region` |
| Read / metadata | `read_data_from_excel`, `export_worksheet_table`, `get_workbook_metadata`, `get_merged_cells`, `get_data_validation_info` |
| Write values | `write_data_to_excel` |
| Formulas | `apply_formula`, `validate_formula_syntax` |
| Structure | `create_workbook`, `create_worksheet`, `delete_worksheet`, `rename_worksheet`, `copy_worksheet` |
| Rows/columns | `insert_rows`, `insert_columns`, `delete_sheet_rows`, `delete_sheet_columns` |
| Ranges | `copy_range`, `delete_range`, `format_range`, `merge_cells`, `unmerge_cells` |
| Objects | `create_table`, `create_chart`, `create_pivot_table` |
| Validation | `validate_excel_range` |

## Routing reminder

Prefer **`references/excel-mcp-server.md`** default order: **MCP → Python → `recalc.py`** per situation. Open-workbook Q&A: `excel_list_open_workbooks(detail=active_context)` → `list_tables` → `query_table` (or `map_sheet_layout` / `query_region`); reserve `export_worksheet_table` for non-table full-grid export.
