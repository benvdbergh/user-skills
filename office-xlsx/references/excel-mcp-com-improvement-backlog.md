# Excel MCP × office-xlsx — COM cooperation improvement backlog

**Date:** 2026-06-23  
**Resolution audit:** 2026-06-23 — **implemented in fork `0.5.0`** (BEN-120–BEN-151) except items marked **deferred** below.  
**Scope:** `office-xlsx` skill, Cursor MCP (`user-excel` / `excel-com-mcp`), local fork `C:\Users\vandenbb\mcp\excel-mcp-server`  
**Trigger:** MyMA packaging extraction — MCP reads returned mostly `null` while the same workbook read via raw `win32com` `.Text` succeeded immediately.

---

## Resolution summary (2026-06-23)

| Backlog area | Status | Notes |
|--------------|--------|-------|
| C1 Display-text reads | **Done** | `value_mode=text` → COM `Range.Text` (0.5.0) |
| C2 Routing metadata in response | **Done** | Opt-in `include_routing_metadata` + ADR 0010 `_meta` envelope |
| C3 `auto` + SharePoint open-detection | **Improved** | `workbook_host_identity` alignment; Protected View excluded from COM attach |
| H1–H2, H5 Docstrings / fallback / `.xlsm` | **Done** | See CHANGELOG 0.5.0 |
| H3 `value_mode` | **Partial** | `value` \| `text` only; **`formula` / `text_and_value` deferred** |
| H4 Two MCP installs | **Done** | `docs/operator/mcp-server-ids.md` + README install matrix |
| M1 Bulk export | **Done** | `export_worksheet_table` |
| M2 Active sheet context | **Done** | `excel_list_open_workbooks(detail=active_context)` (not a separate tool) |
| M3 `preview_only` | **Done** | Removed (breaking) |
| M4 Response size | **Done** | `metadata_mode=compact` |
| M5 README hero | **Done** | COM-first wording |
| L1–L3 Logging / tests / `detail` | **Done** | `_meta` opt-in by design; BEN-139 tests; `detail` implemented |
| S1–S7 Skill gaps | **Done** | `excel-mcp-server.md`, escape hatch, server-id registry |
| P2 `evaluate_range` | **Done** | COM-only recalc tool |
| P2 `read_formatted_range` | **N/A** | Use `value_mode=text` instead |
| P1 `get_active_excel_context` | **Absorbed** | `excel_list_open_workbooks(detail=active_context)` |

**Remaining follow-ups:** `value_mode=formula`; roll `include_routing_metadata` to more routed tools; live SharePoint integration tests (mocked coverage exists).

---

## Executive summary

The stack is **architecturally sound** (COM-first routing, SharePoint `FullName` locators, lifecycle tools) but **operationally fragile** for agents:

1. Agents do not follow a **mandatory COM discovery workflow** before reading open workbooks.
2. `read_data_from_excel` returns **`Value2` only** — no display text, no routing metadata in the response.
3. **`workbook_transport=auto`** can silently use the **file backend** on `.xlsm` SharePoint workbooks → stale/empty reads while Excel holds live data.
4. **Skill instructions** describe MCP-first but lack a **checklist**, **failure signatures**, and **bulk-read routing** that would have prevented the MyMA session detour into ad-hoc Python.

**Target state:** Open workbook in Excel → agent calls `excel_list_open_workbooks` → reads with exact `full_name` + `workbook_transport=com` → gets correct values in one or few calls → falls back to a documented script only when range size or fidelity demands it.

---

## Observed failure (MyMA / WMS Kalkulator V 1.12)

| Step | What happened | Result |
|------|----------------|--------|
| 1 | `excel_list_open_workbooks` | OK — SharePoint `https://kion.sharepoint.com/.../WMS Kalkulator V 1.12.xlsm` |
| 2 | `read_data_from_excel` without `workbook_transport` | Mixed: some numerics (`2000`, `MT`), most text cells `null` |
| 3 | `read_data_from_excel` with `workbook_transport=com` | Still many `null`s on `Daten!A1:U10` |
| 4 | Wrong sheet guess (`Sheet1`) | Error — wasted round trip |
| 5 | Direct Python `GetActiveObject` + `.Text` | **129 rows, full English descriptions + prices** in ~4s |

**Root cause (composite):**

- Not using **active sheet** (`Daten`) consistently at first.
- Likely **file vs COM backend ambiguity** — response does not state which backend ran.
- COM path uses **`Range.Value2` / `Cells.Value2` only** — formatted currency strings (`19,900.00 €`) live in **`.Text`**, not in returned JSON.
- **Bulk catalog read** (D2:U191) is outside the skill’s “single range read” sweet spot; agent did not switch to Python/COM script early enough.

---

## Code review findings — `excel-mcp-server`

Ordered by severity. Repo: `C:\Users\vandenbb\mcp\excel-mcp-server`.

### Critical

| ID | Finding | Location | Impact |
|----|---------|----------|--------|
| C1 | **No display-text read path** — COM reader sets `value` from `Value2` only; never `Text`, `TextLocal`, or `NumberFormat` | `routing/com_workbook_service.py` `_read_range_with_metadata_com` (~L684–704) | Currency/formatted/catalog cells appear `null` or raw numbers; agents mis-parse prices |
| C2 | **Executed backend discarded** — `_workbook_dispatch` drops `executed_backend` from `execute_routed_workbook_operation` | `server.py` `_workbook_dispatch` (~L109–121) | Agent cannot tell COM vs file; silent wrong reads look like “empty cells” |
| C3 | **`auto` + open SharePoint workbook can still read via file** if open-detection fails (path normalization, Protected View, encoding) | `routing/routing_backend.py` (~L131–136), `com_workbook_open_detection.py` | Stale on-disk `.xlsm` vs live Excel session |

### High

| ID | Finding | Location | Impact |
|----|---------|----------|--------|
| H1 | **Tool docstring says “Path to Excel file”** — omits SharePoint URL + `workbook_transport` requirement | `server.py` `read_data_from_excel` (~L365–377) | Agents pass local sync path; COM mismatch |
| H2 | **Sparse `Value2` fallback samples only 24 cells** — needs ≥3 mismatches to trigger direct read | `com_workbook_service.py` `_should_fallback_to_direct_read_com` (~L211–235) | Large null matrices may not trigger fallback |
| H3 | **No `value_mode` parameter** (`value` \| `text` \| `formula` \| `both`) | API gap | Workaround: raw win32com outside MCP |
| H4 | **Two MCP installs** — Cursor global `uvx excel-com-mcp@latest` vs `excel-local` fork; Ai-Vault project has **no** excel MCP entry | `~/.cursor/mcp.json`, `Ai-Vault/.cursor/mcp.json` | Version drift; fixes in fork not used |
| H5 | **`.xlsm` + formulas** — file backend (`openpyxl`) does not evaluate formulas; cached values may be empty | `data.py` `read_excel_range_with_metadata` | Null reads when COM not selected |

### Medium

| ID | Finding | Location | Impact |
|----|---------|----------|--------|
| M1 | **No bulk export tool** (e.g. `export_range` → JSON rows, optional row cap) | API gap | 190×17 cells via MCP = chatty, error-prone |
| M2 | **No `get_active_sheet` / `list_sheets` beyond metadata** | API gap | Agents guess `Sheet1` |
| M3 | **`preview_only` on read** — purpose unclear in tool schema; unused in COM path | `com_workbook_service.py` L614 `del preview_only` | Dead parameter confuses agents |
| M4 | **Response size** — full validation metadata per cell inflates payloads | `read_range_with_metadata` | Token/latency cost on large ranges |
| M5 | **README headline** — “without needing Microsoft Excel” conflicts with COM-first operator docs | `README.md` L10 | Wrong mental model for COM workflows |

### Low

| ID | Finding | Location | Impact |
|----|---------|----------|--------|
| L1 | **Logging backend in structured log only** — not exposed to MCP client | `routed_dispatch.py` | Harder to debug without `excel-mcp.log` |
| L2 | **Tests strong for routing wiring**; fewer integration tests with real Excel + SharePoint URL shapes | `tests/` | Regression risk on COM edge cases |
| L3 | **`excel_list_open_workbooks` `detail` param reserved/ignored** | MCP schema | Minor API noise |

**Tests run (subset):** `test_com_workbook_service.py`, `test_read_class_com_wiring.py` — **23 passed**.

---

## Skill (`office-xlsx`) gaps

| ID | Gap | Recommendation |
|----|-----|----------------|
| S1 | No **mandatory COM checklist** at top of `excel-mcp-server.md` | Add § “Open workbook workflow (Windows)” with ordered steps |
| S2 | Bulk threshold **not numeric** — “many rows” is vague | Rule: **>50 rows or >10 columns of catalog extraction → Python COM script or MCP bulk tool** |
| S3 | **Failure signatures** missing | Document: “all/most `value: null` + workbook open → force `com`, verify sheet, try `Text` mode or script” |
| S4 | **win32com escape hatch** not in skill | Add `references/com-python-escape-hatch.md` (minimal template) for Windows when MCP fidelity fails |
| S5 | **MCP server id confusion** — skill says `user-excel`; global config is `excel` / `excel-local` | Align naming in skill + operator doc; document which server Ai-Vault uses |
| S6 | **No pre-read tool schema reminder** — skill says read MCP descriptors but not **when** (before first call) | Add to workflow routing table |
| S7 | **Cursor project MCP** — Ai-Vault `.cursor/mcp.json` lacks excel | Add `excel-local` with `EXCEL_MCP_ALLOWED_URL_PREFIXES` for Kion SharePoint |

### Proposed COM golden path (for skill)

```text
1. excel_list_open_workbooks
2. Copy active workbook full_name (https://… if SharePoint)
3. get_workbook_metadata(filepath, workbook_transport=com) → sheet names
4. read_data_from_excel(..., workbook_transport=com) on confirmed sheet
5. If values null but Excel UI shows data:
   a. Confirm backend (see MCP improvement C2)
   b. Retry with value_mode=text (when implemented) OR
   c. Run approved Python COM export script (skill reference)
6. Bulk catalog (>50 rows): script first, not repeated MCP reads
```

---

## Missing / desired MCP tools

| Tool | Purpose | Priority |
|------|---------|----------|
| `read_data_from_excel` **`value_mode`** | `value` (default), `text`, `formula`, `text_and_value` | P0 |
| **`export_worksheet_table`** | Read used range or A1:Z{n} as compact row array; optional `max_rows` | P0 |
| **`get_active_excel_context`** | Active workbook `full_name`, active sheet name, selection | P1 |
| **`read_data_from_excel` response meta** | `_meta: { backend, routing_reason, duration_ms }` | P1 |
| **`evaluate_range`** | Force recalc of sheet/range via COM | P2 |
| **`read_formatted_range`** | Shorthand for `value_mode=text` on a range | P2 |

---

## Operator / setup improvements

### MCP configuration (recommended)

Use **local fork** with COM extra (matches README “local clone” section):

```json
"excel": {
  "command": "uv",
  "args": [
    "run",
    "--project",
    "C:/Users/vandenbb/mcp/excel-mcp-server",
    "--extra",
    "com",
    "excel-com-mcp",
    "stdio"
  ],
  "env": {
    "EXCEL_MCP_ALLOWED_URL_PREFIXES": "https://kion.sharepoint.com/",
    "EXCEL_MCP_TRANSPORT": "auto"
  }
}
```

Add the same (or reference global) to **Ai-Vault** `.cursor/mcp.json` so project sessions always have Excel MCP.

### Environment variables to document in skill

| Variable | Purpose |
|----------|---------|
| `EXCEL_MCP_ALLOWED_URL_PREFIXES` | Allow Kion SharePoint `filepath` locators |
| `EXCEL_MCP_ALLOWED_PATHS` | Optional disk allowlist for synced copies |
| `EXCEL_MCP_TRANSPORT` | Default `auto` \| `com` \| `file` |
| `EXCEL_MCP_LOG_FULL_PATHS` | Debug routing (operators only) |

---

## Implementation roadmap (suggested)

### Phase 1 — Agent reliability (no Excel API breaking changes)

1. **Skill:** COM golden path + failure signatures + bulk threshold (S1–S6).
2. **MCP:** Return `_meta.backend` + `routing_reason` on read responses (C2).
3. **Operator:** Standardize on `excel-local` + SharePoint URL prefix (H4, S7).

### Phase 2 — Read fidelity

1. **`value_mode=text`** on COM reads using `Range.Text` (C1, H3).
2. **`export_worksheet_table`** for catalog extraction (M1).
3. **`get_active_excel_context`** (M2).

### Phase 3 — Hardening

1. Widen / tune `_should_fallback_to_direct_read_com` (H2).
2. Integration tests with mocked SharePoint `FullName` + formatted cells (L2).
3. Align README hero text with COM-first reality (M5).

---

## skill-set maintenance actions

| Action | Owner |
|--------|--------|
| Bump `office-xlsx` `metadata.version` after skill reference updates | skill-set |
| Add this file to skill `references/` and link from `excel-mcp-server.md` | office-xlsx |
| Update `skill-relationships.json` edge `office-xlsx` → `user-excel` with COM caveats | skill-set |
| Track MCP fixes in fork `CHANGELOG.md`; pin Ai-Vault to local project once stable | operator |

---

## References

- Local MCP repo: `C:\Users\vandenbb\mcp\excel-mcp-server`
- Skill: `~/.claude/skills/office-xlsx/SKILL.md`
- Operator contract: `~/.claude/skills/office-xlsx/references/excel-mcp-server.md`
- ADRs: `docs/architecture/adr/0008-com-first-default-and-file-lifecycle-tools.md`, `0009` (open workbook discovery)
