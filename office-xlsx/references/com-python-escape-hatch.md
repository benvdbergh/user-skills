# win32com Python escape hatch (Windows, last resort)

**Boundary:** Use **Excel MCP first** through the full [COM golden path](excel-mcp-server.md#open-workbook-workflow-windows--mandatory-com-golden-path) and [null-value playbook](excel-mcp-server.md#com-read-failure-signatures). A standalone **pywin32** script is **not** an MCP tool and is **not** supported by this server—only after documented failure signatures are exhausted.

## When MCP vs script

| Use **Excel MCP** | Use **approved COM script** (this reference) |
|-------------------|-----------------------------------------------|
| Discovery, scoped reads/writes, formulas, formatting, lifecycle tools | MCP unavailable or chatty for **>50 rows / >10 columns** and no bulk MCP tool |
| Agent-integrated workflows with routing metadata | `_meta.workbook_backend` is **`com`** but cells stay **`value: null`** after retries with **`value_mode=text`** on `read_data_from_excel` |
| Repeatable, tool-schema operations | One-off export/read where **`Range.Text`** (or equivalent) succeeds when MCP `.Value` reads do not |

## Concurrency — do not fight the MCP server

Excel automation is **single-threaded apartment (STA)**. The MCP server serializes COM on its own worker thread (`ComThreadExecutor`).

- **Do not** run a concurrent **win32com** script against a workbook the **MCP server is actively using** (same Excel session, same open workbook).
- Finish or **pause MCP Excel tool calls** before running a script; prefer a **separate process** after the agent session is idle on that workbook.
- Never run the script **in parallel** with ongoing MCP reads/writes on the same `FullName`.

## Minimal approved STA template

Copy, adapt range/sheet, run **once** outside MCP (requires `pip install pywin32` or `excel-com-mcp[com]`). **`filepath`** must be the exact **`full_name`** from `excel_list_open_workbooks` (often `https://…` for SharePoint).

```python
#!/usr/bin/env python3
"""One-off COM read — last resort after MCP COM golden path + failure playbook."""
import json
import sys

import pythoncom
import win32com.client


def read_sheet_text(full_name: str, sheet_name: str, address: str | None = None) -> list[list[str]]:
    pythoncom.CoInitialize()  # STA on this thread
    try:
        xl = win32com.client.GetActiveObject("Excel.Application")
        wb = None
        for i in range(1, xl.Workbooks.Count + 1):
            if xl.Workbooks(i).FullName == full_name:
                wb = xl.Workbooks(i)
                break
        if wb is None:
            raise RuntimeError(f"Workbook not open in Excel: {full_name!r}")
        ws = wb.Worksheets(sheet_name)
        rng = ws.Range(address) if address else ws.UsedRange
        rows, cols = rng.Rows.Count, rng.Columns.Count
        grid: list[list[str]] = []
        for r in range(1, rows + 1):
            row: list[str] = []
            for c in range(1, cols + 1):
                row.append(str(rng.Cells(r, c).Text))
            grid.append(row)
        return grid
    finally:
        pythoncom.CoUninitialize()


if __name__ == "__main__":
    # argv: full_name sheet_name [A1:Z500]
    full_name, sheet = sys.argv[1], sys.argv[2]
    addr = sys.argv[3] if len(sys.argv) > 3 else None
    print(json.dumps(read_sheet_text(full_name, sheet, addr), ensure_ascii=False))
```

**Notes:** Prefer **`.Text`** for formatted currency/display cells. Do not call **`Save`** unless the user explicitly asked to persist script-side edits. For bulk catalog extraction, write JSON/CSV from the grid instead of many MCP round trips.

## Related

- Operator MCP contract: [`excel-mcp-server.md`](excel-mcp-server.md)
- Server README: [COM workflow / win32com boundary](https://github.com/benvdbergh/excel-mcp-server/blob/main/README.md#com-execution-threading-windows)
