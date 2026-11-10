# Legacy python-pptx scripts (deprecated)

Related: SKILL.md (skill root), `mcp-tools.md`.

**When to load:** only to recognize an old command. Not a workflow.

These files remain on disk so older notes that name them still resolve. Do not run them for new PowerPoint work. Do not use them when `user-powerpoint` is missing. Degraded mode in SKILL.md is the stop path.

| Deprecated file | Former role | Current replacement |
|-----------------|-------------|---------------------|
| `scripts/inventory.py` | Text inventory | `slide_snapshot` |
| `scripts/replace.py` | Bulk text replace | `populate_placeholder` (confirm bulk rewrites) |
| `scripts/rearrange.py` | Duplicate, reorder, delete by index | `manage_slide` and `add_slide_with_layout` |
| `scripts/thumbnail.py` | Thumbnail grids via LibreOffice | `slide_snapshot` with `include_screenshot` true |
| `scripts/html2pptx.js` | HTML to PPTX | `populate_placeholder` HTML tags (`content-formatting.md`) |
| `references/ooxml.md` | Unpack and edit PPTX XML | Not a default path |
| `references/html2pptx.md` | html2pptx.js usage | Not a default path |

LibreOffice is not a substitute for PowerPoint COM.
