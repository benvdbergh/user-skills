---
name: office-pptx
description: >-
  Default skill for all PowerPoint work. Drives the powerpoint MCP (config key
  powerpoint, Cursor namespace user-powerpoint) to create, edit, and visually
  check .pptx slide decks in Microsoft PowerPoint on Windows. Use when the user
  mentions PowerPoint, pptx, slide deck, presentation, slides, or a .pptx file.
  KION-branded decks escalate to kion-pptx. Do not use for Word documents or
  Excel workbooks.
license: MIT
compatibility: >-
  Windows only. Requires Microsoft PowerPoint and the user-level powerpoint MCP
  (package powerpoint-mcp, launched with uvx).
metadata:
  scope: global
  tier: supporting
  version: 0.2.1
  mcp-server: powerpoint
---

<!-- Optimization: v0.2.1
  - Default execution is the powerpoint MCP (namespace user-powerpoint). python-pptx scripts are no longer a workflow.
  - Visual QA is slide_snapshot, not thumbnail grids.
  - Missing MCP or missing PowerPoint stops the task. No LibreOffice or python-pptx fallback.
  - uvx must pin mcp>=1.14,<2. Unpinned uvx resolves mcp 2.x and the server fails on FastMCP import.
-->

# office-pptx

MCP orchestrator for Microsoft PowerPoint (skill-set category: **MCP Enhancement**). This skill owns generic `.pptx` execution. It does not own brand rules.

The only execution path is the **powerpoint** MCP. Call tools with `CallDynamicTool` on namespace `user-powerpoint`. Do not run `scripts/inventory.py`, `scripts/replace.py`, `scripts/rearrange.py`, `scripts/thumbnail.py`, or `scripts/html2pptx.js` for new work.

**Load on demand:** `references/mcp-tools.md` (parameters), `references/content-formatting.md` (HTML, LaTeX, plots), `references/skill-escalation.md` (boundaries).

## Discover tools first

Cursor exposes the user-level config key `powerpoint` as namespace `user-powerpoint`.

1. Call `GetDynamicTools` on `user-powerpoint` before the first `CallDynamicTool` in the session.
2. Treat the live schema as authoritative. `references/mcp-tools.md` records parameter names verified from the `powerpoint_mcp/` source; if the live schema disagrees, follow the live schema.
3. If the namespace is missing, still loading, in error, or has no tools, use **Degraded mode**. Do not invent tool names.

Install location (user-level Cursor MCP config, once): `~/.cursor/mcp.json`, server key `powerpoint`, command `uvx`, args `--with`, `mcp>=1.14,<2`, `powerpoint-mcp`. Package name on PyPI: `powerpoint-mcp`. The `mcp<2` pin is required: powerpoint-mcp imports `mcp.server.fastmcp`, which mcp 2.x removed. Windows only. COM automation needs Microsoft PowerPoint installed.

## Degraded mode

Stop when `user-powerpoint` is unavailable, a call reports that PowerPoint is not installed or not reachable, or no presentation can be opened because PowerPoint is missing.

Tell the user to:

1. Add the user-level MCP server key `powerpoint` (`uvx --with mcp>=1.14,<2 powerpoint-mcp`) and reload MCP.
2. Install and open Microsoft PowerPoint.

Do not fall back to python-pptx, the legacy scripts, LibreOffice, or HTML-to-PPTX generation. Do not create a partial deck another way.

## MCP Dependencies

- **Server:** config key `powerpoint`; inspect namespace `user-powerpoint`.
- **Primary tools:** `manage_presentation`, `slide_snapshot`, `switch_slide`, `add_speaker_notes`, `populate_placeholder`, `manage_slide`, `list_templates`, `analyze_template`, `add_slide_with_layout`, `add_animation`, `evaluate`.
- **Usage:** `manage_presentation` opens, creates, saves, and closes. `list_templates` and `analyze_template` choose layouts. `add_slide_with_layout` and `manage_slide` change slide structure. `populate_placeholder` and `add_speaker_notes` write content. `add_animation` adds entrance effects. `slide_snapshot` is the QA gate. `evaluate` is the last resort for batch work the focused tools cannot do. The registered tool name is `evaluate` (implementation function `powerpoint_evaluate`). Do not call a tool named `powerpoint_evaluate`.

Parameter detail: `references/mcp-tools.md`.

## Tool Usage Mapping

| Workflow step | MCP tool | Purpose | Safety level |
|---------------|----------|---------|--------------|
| Confirm the server and schemas | `GetDynamicTools` on `user-powerpoint` | Bind to live tools | Safe |
| Open a deck | `manage_presentation` `action=open` | Load an existing file | Safe |
| Create a new file | `manage_presentation` `action=create` | Blank deck or copy from `template_path` | Safe when the destination path does not exist |
| Save in place or over an existing path | `manage_presentation` `action=save` or `save_as` | Persist | Requires Confirmation when the target file already exists |
| List installed templates | `list_templates` | Personal, User, and System templates | Safe |
| Inspect layouts | `analyze_template` | Layout names, placeholders, screenshots | Safe |
| Add a layout slide | `add_slide_with_layout` | New slide that keeps template styling | Safe |
| Go to a slide | `switch_slide` | 1-based navigation | Safe |
| Read a slide and capture QA | `slide_snapshot` | Text, charts, tables, notes, optional PNG | Safe |
| Fill one placeholder | `populate_placeholder` | Text, HTML, image, or matplotlib | Safe on a new or empty placeholder |
| Replace text across many shapes | repeated `populate_placeholder` | Bulk rewrite | Requires Confirmation |
| Speaker notes | `add_speaker_notes` | Add or replace notes | Safe when the user asked for notes |
| Duplicate or move a slide | `manage_slide` | Restructure | Safe when the user asked to rearrange |
| Delete a slide | `manage_slide` `operation=delete` | Remove a slide | Requires Confirmation |
| Entrance animation | `add_animation` | Fade, appear, fly, wipe, or zoom | Safe when the user asked for motion |
| Batch or geometry the focused tools cannot do | `evaluate` | Python in the PowerPoint COM context | Requires Confirmation |

## Tool Safety Policy

- **Safe:** `list_templates`, `analyze_template`, `switch_slide`, `slide_snapshot`, opening a file, creating a presentation at a new path, adding slides, filling empty placeholders, speaker notes the user requested, and animations the user requested.
- **Requires Confirmation:** overwriting an existing `.pptx` (`save`, `save_as`, or `create` onto a path that already exists); `manage_slide` delete; bulk clears or bulk placeholder rewrites; `evaluate` (arbitrary COM Python; implementation name `powerpoint_evaluate`).
- **Never:** silent destructive edits (deleting slides, wiping placeholders, or saving over a file without stating what will change); using LibreOffice as a substitute for PowerPoint COM; treating the python-pptx scripts as the default.

`add_animation` replaces any existing animation on that shape. Say so before applying it to a shape that already animates.

Save or `save_as` before `action=close`. Close can drop unsaved changes.

## Core workflows

Slide numbers on `switch_slide`, `slide_snapshot`, `populate_placeholder`, `add_speaker_notes`, `add_animation`, `manage_slide`, and `evaluate` are **1-based**. `add_slide_with_layout` `after_slide` is the insert-after index: `0` makes the new slide number 1.

### Create a deck

1. Discover `user-powerpoint`. Stop on degraded mode.
2. `manage_presentation` `action=create` with a new `file_path`. To start from a `.potx` or `.pptx` template file, also pass `template_path`. Confirm first if `file_path` already exists.
3. The create reply can say "Has 0 slides" even when a template file was opened. Trust `slide_snapshot`, not that sentence.
4. Add slides with `add_slide_with_layout` when the template is in `list_templates`. Otherwise duplicate a slide that is already in the open file (`manage_slide`).
5. `slide_snapshot` the target slide. Copy placeholder names from that result into `populate_placeholder`. Formatting: `references/content-formatting.md`.
6. QA with `slide_snapshot` and `include_screenshot` true. Read the PNG it returns.
7. `save` or `save_as`, then `close`.

### Edit an existing deck

1. `manage_presentation` `action=open` with the file path.
2. `slide_snapshot` the slides you will change (`include_screenshot` true when layout matters). Use the returned shape names. Do not guess them.
3. `switch_slide` as you move. Edit with `populate_placeholder`, `add_speaker_notes`, `manage_slide`, or `add_animation`.
4. Confirm before delete, bulk text replacement, or save over the original. Prefer `save_as` to a new path when the user did not ask to overwrite.
5. Snapshot again and read the screenshot before close.

### Template-driven assembly

1. `list_templates` for Personal, User, and System names.
2. `analyze_template` with `source` of `current`, a template name, or a full path. Use `detailed` true when you need placeholder coordinates. Read the layout screenshots.
3. Open or create the working deck first. `add_slide_with_layout` needs an open presentation and a **template name** from `list_templates` (`template_name`, `layout_name`, `after_slide`). It does not take an arbitrary file path.
4. A local template that is not in those folders: `manage_presentation` `create` with `template_path`, or `analyze_template` on that path, then duplicate existing slides. Adding a custom layout that is only inside the open file, and is not a named catalog template, is `evaluate` work and needs confirmation.
5. Populate, snapshot, save.

### Visual QA

`slide_snapshot` replaces thumbnail grids. For QA set `include_screenshot` to true. The MCP default is false (the underlying helper defaults to true; the tool you call does not). Screenshots are written under `~/.powerpoint-mcp/` (fallback: the temp `powerpoint-mcp-output` directory). Template analysis screenshots use a subdirectory of `~/.powerpoint-mcp/`. Read the PNG with the Read tool. Fix overlap, overflow, and empty placeholders, then snapshot again.

## Workflow routing

| Workflow | Trigger | Where |
|----------|---------|--------|
| Create a deck | "create a deck", "new presentation", "blank PowerPoint" | Create a deck (above); `references/mcp-tools.md` |
| Edit a deck | "update this PowerPoint", "edit this pptx", "change slide N" | Edit an existing deck |
| Template assembly | "use this template", "add a layout", `.potx` | Template-driven assembly |
| Visual QA | "check the slides", "screenshot", layout review | Visual QA; `slide_snapshot` |
| Formatted content | bold, bullets, color, LaTeX, matplotlib, speaker notes | `references/content-formatting.md` |
| Brand, Word, or Excel | KION, `.docx`, workbook charts | `references/skill-escalation.md` |
| Old python-pptx scripts | inventory, replace, rearrange, thumbnail, html2pptx | `references/legacy-python-pptx.md` — do not run them |

## Examples

### Example 1: New deck from a template file

User: "Create `briefing.pptx` from `templates/corporate.potx` with a title and three bullets."

1. `GetDynamicTools` on `user-powerpoint`.
2. `manage_presentation` `action=create`, `template_path` pointing at the potx, `file_path` pointing at a new `briefing.pptx` (confirm if that file exists).
3. `analyze_template` `source=current`. `add_slide_with_layout` if that template name is listed; otherwise duplicate the title slide that came in with the file.
4. `slide_snapshot` to read placeholder names. `populate_placeholder` for the title and a `ul`/`li` body (`references/content-formatting.md`).
5. `slide_snapshot` with `include_screenshot` true. Read the PNG. `save`, then `close`.

### Example 2: Edit one slide in an existing deck

User: "On slide 4 of `q3.pptx`, replace the title and add speaker notes."

1. `manage_presentation` `action=open`.
2. `slide_snapshot` `slide_number=4`, `include_screenshot` true.
3. `populate_placeholder` with the exact title shape name. `add_speaker_notes` `slide_number=4`.
4. Snapshot slide 4 again. `save_as` to a new file unless the user asked to overwrite `q3.pptx`.

### Example 3: Progressive bullets

User: "Reveal the bullets on slide 2 one at a time."

1. Snapshot slide 2 and copy the body shape name.
2. If the bullets must animate separately, wrap each group in `para` tags (`references/content-formatting.md`), then `populate_placeholder`.
3. `add_animation` with `effect=fade` or `fly` and `animate_text=by_paragraph`.
4. Snapshot with a screenshot before save.

## Brand and neighbors

KION colors, typography, and which KION layout to pick belong to skill `kion-pptx`. That skill layers brand on top of this execution skill. This skill still performs the PowerPoint MCP calls.

Word is `user-word` (skill `office-docx`). Excel workbooks and charts-as-workbooks are `user-excel` (skill `office-xlsx`). Boundaries: `references/skill-escalation.md`.
