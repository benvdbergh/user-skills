# PowerPoint MCP tools

Related: SKILL.md (skill root), `content-formatting.md`, `skill-escalation.md`.

**When to load:** before the first `CallDynamicTool` to `user-powerpoint`, and whenever a parameter name or default is unclear.

**Source:** parameter names below were read from `powerpoint_mcp/server.py` (`@mcp.tool` wrappers) and the matching `powerpoint_mcp/tools/*.py` implementations on `https://github.com/Ayushmaniar/powerpoint-mcp` (`main`). Live `GetDynamicTools` schemas win if they differ.

## Core practices

- Namespace: `user-powerpoint`. Config key: `powerpoint`.
- Windows only. Microsoft PowerPoint must be installed. The server uses COM (`pywin32`).
- Focused tools first. `evaluate` last, and only after confirmation.
- Slide arguments are 1-based except `add_slide_with_layout.after_slide` (insert-after; `0` places the new slide at position 1).
- Shape and placeholder names come from `slide_snapshot` or `analyze_template`. Matching for populate is case-insensitive exact name.
- Pass the file path the user gave. Forward slashes are fine (`os.path.abspath` on Windows).

## manage_presentation

Entry point. Actions: `open`, `close`, `create`, `save`, `save_as`.

| Parameter | Required | Role |
|-----------|----------|------|
| `action` | yes | One of the five actions |
| `file_path` | open and create | File to open, or immediate save path after create |
| `save_path` | save_as | Destination path |
| `template_path` | no | Template file used only with `create` |
| `presentation_name` | no | Which presentation `close` targets; omit to close the active one |

`create` with `template_path` opens that file, then `SaveAs` to `file_path` when `file_path` is set. Confirm when the destination already exists. The success text can say "Has 0 slides" even if the opened template has slides. Check with `slide_snapshot`.

`save` writes the current path. A presentation that has never been saved needs `save_as`. Save before `close`.

## slide_snapshot

Visual and structural QA: shapes, text, charts, tables, notes, layout. Optional PNG with bounding boxes.

| Parameter | Default on the MCP tool | Role |
|-----------|-------------------------|------|
| `slide_number` | current slide | 1-based; omit to use the active slide |
| `include_screenshot` | `false` | `true` for visual QA |
| `screenshot_filename` | `slide-{timestamp}.png` | File name only |

The Python helper `powerpoint_snapshot` defaults `include_screenshot` to true. The MCP tool you call defaults it to **false**. Pass true for QA.

PNGs go to `~/.powerpoint-mcp/`. If that directory cannot be created, the fallback is the temp `powerpoint-mcp-output` directory. Read the returned PNG path.

## switch_slide

| Parameter | Required | Role |
|-----------|----------|------|
| `slide_number` | yes | 1-based destination |

## add_speaker_notes

Replaces notes on the slide.

| Parameter | Required | Role |
|-----------|----------|------|
| `slide_number` | yes | 1-based |
| `notes_text` | yes | Full notes text |

## populate_placeholder

| Parameter | Default | Role |
|-----------|---------|------|
| `placeholder_name` | required | Exact shape name from a snapshot, case-insensitive |
| `content` | required | Text (optional HTML), image path, or matplotlib code |
| `content_type` | `auto` | `text`, `image`, `plot`, or `auto` |
| `slide_number` | current slide | 1-based |

`auto` is an image only when `content` ends with `.png`, `.jpg`, `.jpeg`, `.gif`, `.bmp`, `.tiff`, `.webp`, or `.svg`. Otherwise it is text. Matplotlib is **not** auto-detected; pass `content_type=plot`.

Formatting and plot rules: `content-formatting.md`.

## manage_slide

| Parameter | Required | Role |
|-----------|----------|------|
| `operation` | yes | `duplicate`, `delete`, or `move` |
| `slide_number` | yes | 1-based slide to operate on |
| `target_position` | move: yes; duplicate: no | 1-based destination. Duplicate defaults to just after the original |

Cannot delete the last remaining slide. The tool switches to the affected slide afterward. Delete needs confirmation.

## list_templates

No parameters. Scans Personal (Documents/Custom Office Templates), User (AppData/Roaming/Microsoft/Templates), and System (Microsoft Office Templates under Program Files). Returns `.potx`, `.potm`, and `.pot` names.

## analyze_template

| Parameter | Default | Role |
|-----------|---------|------|
| `source` | `current` | `current`, a template name, or a full path (`.potx`, `.potm`, `.pot`, `.pptx`, `.pptm`, `.ppt`) |
| `detailed` | `false` | `true` adds placeholder position and size |

Screenshots are always produced, under `~/.powerpoint-mcp/` in a per-template folder. `detailed` only changes how much text is returned.

## add_slide_with_layout

Needs a presentation already open.

| Parameter | Required | Role |
|-----------|----------|------|
| `template_name` | yes | Name from `list_templates`, not a file path |
| `layout_name` | yes | Layout name from `analyze_template` (match is case-insensitive) |
| `after_slide` | yes | Insert after this index. `0` through current slide count. New slide number is `after_slide + 1` |

The tool loads that named template's design so styling stays with the layout. A file that is not in the template catalog cannot be passed here. Open it with `manage_presentation` (`template_path` or `open`) and duplicate slides, or use `analyze_template` on the path.

## add_animation

Entrance effects only. Replaces any animation already on that shape. Click-triggered. Duration is fixed at 0.5 seconds inside the tool (not a parameter).

| Parameter | Default | Role |
|-----------|---------|------|
| `shape_name` | required | Shape name from `slide_snapshot` |
| `effect` | `fade` | `fade`, `appear`, `fly`, `wipe`, `zoom` |
| `animate_text` | `all_at_once` | `all_at_once` or `by_paragraph` |
| `slide_number` | current slide | 1-based |

`by_paragraph` follows PowerPoint paragraphs. `para` tags create those breaks; `ul`/`ol` stay one animation unit (`content-formatting.md`).

## evaluate

Registered MCP name: `evaluate`. Implementation: `powerpoint_evaluate`. Requires confirmation.

| Parameter | Default | Role |
|-----------|---------|------|
| `code` | required | Python source |
| `slide_number` | current slide | 1-based |
| `shape_ref` | none | Shape id or name from `slide_snapshot`; binds `shape` |
| `description` | none | Short intent string |

Names in the execution context:

| Name | What it is |
|------|------------|
| `ppt` | PowerPoint application |
| `presentation` | Active presentation |
| `slide` | Target slide |
| `shape` | Set only when `shape_ref` matches |
| `math` | Python `math` |
| `skills` | Wrappers for the focused tools |

`skills` methods (from `powerpoint_mcp/tools/skills.py`): `populate_placeholder`, `snapshot` (this wrapper defaults `include_screenshot` to true), `switch_slide`, `add_speaker_notes`, `list_templates`, `analyze_template`, `add_slide_with_layout`, `manage_presentation`, `manage_slide`.

Use `skills` for text, notes, and placeholder content. Direct COM assignment such as `TextRange.Text = ...` wipes formatting. COM is for geometry the focused tools cannot express: position, size, rotation, and similar shape-level properties. Do not use `evaluate` to avoid a confirmation on delete or overwrite.

## Examples

Open, read, fill, save to a new file:

1. `manage_presentation` `action=open`, `file_path` = the user's deck.
2. `slide_snapshot` `slide_number=1`, `include_screenshot=true`.
3. `populate_placeholder` `placeholder_name` = the snapshot's title name, `content` = the new title.
4. `manage_presentation` `action=save_as`, `save_path` = a new file.

## Frameworks

| Rule | Source |
|------|--------|
| MCP tool names and parameters | `powerpoint_mcp/server.py` |
| HTML, images, plots | `powerpoint_mcp/tools/populate_placeholder.py` |
| Screenshot directory | `powerpoint_mcp/tools/snapshot.py` `get_output_file` |
| Template name vs path | `add_slide_with_layout.py` uses `find_template_by_name`; `analyze_template.py` `resolve_template_source` accepts a path |

## No-gos

- Calling `powerpoint_evaluate` (not registered). Call `evaluate`.
- Assuming `include_screenshot` defaults to true on `slide_snapshot`.
- Passing a file path as `add_slide_with_layout.template_name`.
- `content_type=auto` for matplotlib.
- python-pptx, LibreOffice, or thumbnail scripts as a stand-in. See `legacy-python-pptx.md`.

## Further reading

- Repository: `https://github.com/Ayushmaniar/powerpoint-mcp`
- Tool wrappers: `powerpoint_mcp/server.py`
- Parent workflow: SKILL.md
