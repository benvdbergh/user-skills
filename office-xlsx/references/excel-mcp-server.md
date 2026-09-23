# Excel MCP server (`excel-com-mcp` / Cursor `user-excel`)

Authoritative operator details (transports, env vars, allowlists, `filepath` rules) live in the fork [**README**](https://github.com/benvdbergh/excel-mcp-server/blob/main/README.md) and [**TOOLS.md**](https://github.com/benvdbergh/excel-mcp-server/blob/main/TOOLS.md) (`excel-com-mcp` / **`user-excel-local`**). This file is the **office-xlsx** skill’s default execution contract: use this MCP **first** when it is configured, then fall back to openpyxl / pandas / `scripts/recalc.py` as described in `SKILL.md`.

**Known gaps / improvement backlog (COM + agents):** [`excel-mcp-com-improvement-backlog.md`](excel-mcp-com-improvement-backlog.md)

## When to load this reference

Load when routing workbook work in Cursor (or any host that exposes MCP tools). Confirm an Excel MCP server is enabled — see [server id registry](https://github.com/benvdbergh/excel-mcp-server/blob/main/docs/operator/mcp-server-ids.md) (`user-excel` or `user-excel-local`) — before assuming tools exist.

## Before first MCP call (session)

**Schema inspection:** If the host tool descriptions you can see already list **`filepath`**, **`workbook_transport`**, and **`sheet_name`**, skip per-tool schema fetches. One schema check per session is enough only when those three are missing from the descriptions you can see.

| Parameter | Why |
|-----------|-----|
| **`filepath`** | Workbook identity — absolute disk path or exact `https://` **`full_name`** from discovery |
| **`workbook_transport`** | `auto` \| `file` \| `com` — selects workbook backend, not MCP wire transport |
| **`sheet_name`** | Required on most sheet tools; prefer `list_tables` / `map_sheet_layout` / `get_workbook_metadata` over guessing `Sheet1` |

Full JSON schemas and per-tool notes: **[TOOLS.md](https://github.com/benvdbergh/excel-mcp-server/blob/main/TOOLS.md)** (fork repo root; upstream [TOOLS.md](https://github.com/haris-musa/excel-mcp-server/blob/main/TOOLS.md)).

## Open workbook orientation (Windows) — ordered recipe

Use this **short ordered path** for questions about a workbook already open in Excel (catalog lookup, price list, component register, filtered subset):

1. **`excel_list_open_workbooks(detail=active_context)`** — Enumerate open workbooks; copy the exact **`full_name`** into **`filepath`** for all downstream tools ([ADR 0009](https://github.com/benvdbergh/excel-mcp-server/blob/main/docs/architecture/adr/0009-open-workbook-discovery-tool.md)). For SharePoint, **`full_name`** is usually `https://…`, not the synced disk path ([ADR 0006](https://github.com/benvdbergh/excel-mcp-server/blob/main/docs/architecture/adr/0006-cloud-workbook-locator-sharepoint-urls.md)).
2. **`list_tables(filepath, detail=schema, workbook_transport=com)`** — Native ListObject catalog (sheet, name, columns). Prefer this before sheet walking or range guesses.
3. **Subset of a native table?** One **`query_table`**: pass **`columns`** (identity + the fields the question needs) and a **single-column `where`**. Do not walk other sheets unless that filter returns no rows. Tables wider than the query projection cap are a **`columns` + `where`** problem — **not** a reason to call `export_worksheet_table`.
4. **Not a ListObject?** **`map_sheet_layout`** then **`query_region`** with the same projection/filter pattern.
5. **Small range / cell metadata only:** `read_data_from_excel` on a confirmed sheet+range. Set **`include_routing_metadata=true`** on the first read when transport is **`auto`** or unset; **skip** it when the call already sets **`workbook_transport=com`**.
6. **Verify routing when needed** — If you requested routing metadata, confirm `_meta.workbook_backend` is `"com"`. If `"file"` under `auto`, see [COM read failure signatures](#com-read-failure-signatures). Last resort: [`com-python-escape-hatch.md`](com-python-escape-hatch.md) (do not run concurrently with MCP on the same workbook).

Cross-link: server operator docs in upstream **README** / **TOOLS.md**; improvement backlog in [`excel-mcp-com-improvement-backlog.md`](excel-mcp-com-improvement-backlog.md).

### Wide ListObject vs bulk export

| Situation | Tool | Rule |
|-----------|------|------|
| Native table; question needs a subset of columns/rows | `query_table` | Project with `columns`; filter with one discriminating `where` clause |
| Native table wider than the projection default (tool requires `columns` above the cap, typically 32) | `query_table` | Projection problem — pass needed columns, or `omit_empty=true` up to 128; **do not** export the whole grid |
| Non-table rectangular grid, or true full-grid catalog export | `export_worksheet_table` | Bulk path for large **non-table** ranges (e.g. >50 rows) |
| Many small `read_data_from_excel` calls on a big non-table grid | Prefer `export_worksheet_table` or COM script | Avoid chatty per-range MCP |

### `query_table` / `query_region` filters

- **`where` is AND-only.** Prefer **one** discriminating column (category, type, name) with `contains` or `eq`.
- **`search`**: optional case-insensitive substring across loaded string cells, AND-combined with `where`. Use it when the topic is not already a single column value.
- **`omit_empty=true`**: after the filter, drop projected columns that are empty on every returned row (`0` and `false` stay). Use it on wide tables so one call can name more columns (up to 128) without hauling blank fields back.
- Do **not** pull every row and search the payload in chat.
- Pass **`columns`**: identity fields plus only what the question needs.

### `value_mode` fidelity (`read_data_from_excel`)

| Mode | Behavior | When |
|------|----------|------|
| **`value`** (default) | Raw cell values | **Amounts, rates, margins**, and other numeric fields — use this first |
| **`text`** | Displayed text (COM: `Range.Text`) | Blank for **hidden columns** and for number formats that hide the value (for example `;;;`). Use only when **`value` is null** and Excel shows a formatted string (currency, dates) |

Wrong prices often come from reading with `value_mode=text` on hidden or custom-format columns. Prefer **`value`**, then fall back to **`text`** only for the null-but-visible case.

## COM read failure signatures

Use when reads return empty/null data but the workbook is visibly populated in Excel.

| Symptom | Likely cause | Action |
|---------|--------------|--------|
| Most/all `value: null`, workbook open in Excel | Routed to **file** backend (stale disk / wrong `filepath`) | Re-read with `include_routing_metadata=true` if transport was `auto`/unset; if `_meta.workbook_backend` is `file`, set `workbook_transport=com` and use `https://` **`full_name`** from step 1 |
| `workbook_backend: file` under `auto` | Local sync path ≠ Excel `FullName` | Call `excel_list_open_workbooks`; replace `filepath` with returned `full_name` |
| Wrong sheet / empty range | Guessed sheet name | Prefer `list_tables` / `map_sheet_layout`, or `get_workbook_metadata(..., workbook_transport=com)`, then re-read |
| SharePoint URL rejected | Allowlist | Set `EXCEL_MCP_ALLOWED_URL_PREFIXES` on the MCP server (see README) |
| Numeric cells null with `value_mode=value`, Excel shows formatted text | Display-only / format edge case | Retry that range with **`value_mode=text`**; last resort [`com-python-escape-hatch.md`](com-python-escape-hatch.md) |

**Worked example (COM attach):** Grid shows numbers in Excel but MCP returns nulls → check `_meta.workbook_backend` (when metadata was requested). If `file`, copy SharePoint `full_name` from `excel_list_open_workbooks`, set `workbook_transport=com`, re-query via `list_tables` / `query_table` or the confirmed sheet. Do not retry the same local path.

## Server identity

**SSOT (do not duplicate):** [MCP server identity registry](https://github.com/benvdbergh/excel-mcp-server/blob/main/docs/operator/mcp-server-ids.md) in the **excel-mcp-server** repo.

| Agent server id | When to use |
|-----------------|-------------|
| **`user-excel`** | Global PyPI install (`mcp.json` key **`excel`**) |
| **`user-excel-local`** | Local fork (`mcp.json` key **`excel-local`**) — preferred for COM and SharePoint allowlists |

Confirm the enabled id in the host MCP panel before calling tools. Package: **`excel-com-mcp`**. Purpose: create/read/edit `.xlsx` / `.xlsm` via **file** (`openpyxl`) and optional **Windows Excel COM**.

## Default execution order (agents)

1. **Excel MCP** — For discovery, table/region queries, reads, small writes, formulas, formatting, tables/charts/pivot helpers, validation calls, and COM-backed session workflows when available.
2. **Python (openpyxl / pandas)** — For bulk generation, large scripted edits, repeatable transforms, or CI-style pipelines when MCP round trips are costly or MCP is absent.
3. **`scripts/recalc.py`** — After structural or formula edits that must be verified as a workbook snapshot (LibreOffice-backed full recalc + error scan); run **after** saving to disk when using file-backed workflows.

If MCP tools are missing or errors indicate COM/file routing mismatch, **do not** retry blindly: switch layer per `SKILL.md` and tell the user what failed.

## `filepath`: workbook identity

Every workbook-scoped tool accepts **`filepath`** (same rules for reads and writes):

- **Absolute local path** — Normal file identity; path allowlists (`EXCEL_MCP_ALLOWED_PATHS`) apply when configured on the server.
- **`https://…` cloud locator** — Use when Excel reports a SharePoint-style **`Workbook.FullName`** (must match COM identity). Get it via **`excel_list_open_workbooks`** or Excel VBA Immediate: `? ActiveWorkbook.FullName`. Passing only a synced **disk** path while Excel’s `FullName` is `https://` can prevent COM matching and cause **`auto`** routing to fall back to file mode (**permission denied** while Excel holds the file).

Optional **`workbook_transport`** on routed tools: **`auto`** \| **`file`** \| **`com`** (inherits **`EXCEL_MCP_TRANSPORT`** when omitted). This selects **workbook backend**, not the MCP wire transport (stdio/HTTP).

## Session and lifecycle (Windows + COM)

| Tool | Role |
|------|------|
| **`excel_list_open_workbooks`** | Discovery: JSON list of open workbooks with exact **`full_name`** locators — copy into **`filepath`**. Use **`detail=active_context`** for active workbook/sheet/selection. |
| **`excel_open_workbook`** | Open an existing workbook in Excel so **`auto`** / **`com`** routing can attach. |
| **`excel_close_workbook`** | Close in Excel; optional save before close. |

These tools are **COM-only**; they do not use the same routing matrix as generic workbook ops but align with ADR 0009-style discovery.

## Persistence

Mutating tools do **not** imply an implicit disk save compatible with every backend policy. When you need changes flushed for **`openpyxl`** reads or predictable file snapshots, call **`save_workbook`** (see upstream TOOLS.md). Align reads/writes: COM-first reads may require **`save_workbook`** before **`read_data_from_excel`** if you need on-disk consistency.

## Tool groups (summary)

Use host MCP tool descriptions per [Before first MCP call](#before-first-mcp-call-session). Typical families:

| Area | Representative tools |
|------|----------------------|
| Discovery / metadata | `excel_list_open_workbooks`, `get_workbook_metadata` |
| Tables / regions | `list_tables`, `query_table`, `map_sheet_layout`, `query_region` |
| Read / export | `read_data_from_excel`, `export_worksheet_table`, `get_merged_cells`, `get_data_validation_info` |
| Write / formulas | `write_data_to_excel`, `apply_formula`, `validate_formula_syntax` |
| Structure | `create_workbook`, `create_worksheet`, `copy_worksheet`, `rename_worksheet`, `delete_worksheet` |
| Rows/columns | `insert_rows`, `insert_columns`, `delete_sheet_rows`, `delete_sheet_columns` |
| Ranges | `copy_range`, `delete_range`, `format_range`, `merge_cells`, `unmerge_cells` |
| Objects | `create_table`, `create_chart`, `create_pivot_table` |
| Validation | `validate_excel_range` |
| Lifecycle | `excel_open_workbook`, `excel_close_workbook`, `save_workbook` |

## Operator environment

**Authoritative source:** [excel-mcp-server README](https://github.com/benvdbergh/excel-mcp-server/blob/main/README.md) (fork — not upstream haris-musa). Set these in the MCP host `env` block (example: [`.cursor/mcp.json`](https://github.com/benvdbergh/excel-mcp-server/blob/main/.cursor/mcp.json)).

### Workbook transport default vs per-tool override (ADR 0001)

`EXCEL_MCP_TRANSPORT` sets the **server-wide default workbook backend** (`auto` | `file` | `com`). This is **workbook routing**, not the MCP **wire** transport (stdio / SSE / streamable HTTP). See [ADR 0001](https://github.com/benvdbergh/excel-mcp-server/blob/main/docs/architecture/adr/0001-workbook-transport-vs-mcp-wire-transport.md).

Most workbook tools accept optional **`workbook_transport`** on each call. When provided, it **overrides** `EXCEL_MCP_TRANSPORT` for that invocation only. Discovery / lifecycle tools (`excel_list_open_workbooks`, `excel_open_workbook`, `excel_close_workbook`) are COM-only and do not take `workbook_transport`.

### Server environment variables

| Variable | Purpose | Default when unset |
|----------|---------|-------------------|
| **`EXCEL_MCP_TRANSPORT`** | Default workbook backend for routed tools (`auto`, `file`, or `com`; case-insensitive) | **`auto`** (invalid values raise at read time) |
| **`EXCEL_MCP_ALLOWED_PATHS`** | Optional directory-root allowlist for filesystem `filepath` values (`os.pathsep`-separated; whitespace trimmed; `~` expanded per entry) | **Off** — stdio accepts any absolute path (subject to existing validation); SSE/HTTP use only the `EXCEL_FILES_PATH` jail |
| **`EXCEL_MCP_ALLOWED_URL_PREFIXES`** | When the path allowlist is **on**: semicolon-separated `https://` URL prefixes required for cloud workbook locators (fail-closed if missing or no valid prefix) | **Required** when path allowlist is active; ignored when path allowlist is off |
| **`EXCEL_MCP_COM_STRICT`** | Strict COM routing policy (`1` / `true` / `yes` = strict; `0` / `false` / `no` = relaxed) | **Strict** (`True`) |
| **`EXCEL_MCP_LOG_FULL_PATHS`** | Routing log field `workbook_path`: emit full normalized path instead of basename-only redaction | **Off** — logs basename only; set `1` / `true` / `yes` for break-glass debugging |

Full operator detail, examples, and COM policy interactions: README [Environment Variables & File Path Handling](https://github.com/benvdbergh/excel-mcp-server/blob/main/README.md#environment-variables--file-path-handling), [path allowlist](https://github.com/benvdbergh/excel-mcp-server/blob/main/README.md#optional-path-allowlist-excel_mcp_allowed_paths), [URL prefix allowlist](https://github.com/benvdbergh/excel-mcp-server/blob/main/README.md#url-prefix-allowlist-for-cloud-locators-excel_mcp_allowed_url_prefixes), and [workbook transport and COM policy](https://github.com/benvdbergh/excel-mcp-server/blob/main/README.md#workbook-transport-and-com-policy-not-mcp-wire-transport).

Remote MCP wire transports (SSE / streamable HTTP) may require server-side **`EXCEL_FILES_PATH`** jail paths — **stdio** local setups usually pass absolute **`filepath`** per call.

## Tool safety policy (MCP)

| Class | Guidance |
|-------|-----------|
| **Safe** | Read-only inspection; validations; creating **new** output paths; reads after explicit user consent on scope |
| **Requires confirmation** | Overwrites of production workbooks; destructive sheet/range deletes; bulk mutations |
| **Never** | Guessing SharePoint URLs; ignoring **`full_name`** from discovery; silent overwrite of masters |

## Fallback when MCP is unavailable

Use **openpyxl** / **pandas** plus **`scripts/recalc.py`** from this skill; state clearly that Excel MCP was not used. Do not invent MCP tool calls.

## Relationship to other references

- **`mcp-user-excel.md`** — Short index; detailed routing lives **here**.
- **`SKILL.md`** — Routing table, examples, recalc golden path.
- **`skill-escalation.md`** — Boundaries vs Word/PDF/Slides and non-spreadsheet pipelines.
