# PPTX OOXML reference (vendored)

Deprecated for new PowerPoint work. Execution goes through the powerpoint MCP. See `legacy-python-pptx.md`. Do not unpack or edit PPTX XML as the default path.

Vendored from the upstream `claude-office-skills` repo. Kept so older notes that name this file still resolve.

---

## Key reminders

- `p:txBody` child order: `<a:bodyPr>`, `<a:lstStyle>`, `<a:p>`
- Add `xml:space="preserve"` to text nodes with leading/trailing whitespace
- Keep relationships and content types consistent when editing slides/media
- Prefer validating after edits (when schemas are available)

