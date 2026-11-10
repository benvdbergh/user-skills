# Skill escalation — office-pptx

## Owns

- Generic PowerPoint execution through the powerpoint MCP (namespace `user-powerpoint`): open and save, layouts, placeholders, snapshots, animations, and speaker notes.
- Choosing which MCP tool to call, confirmation before overwrite, delete, bulk clear, and `evaluate`.
- Stopping when that MCP namespace or Microsoft PowerPoint is missing.

## Does not own

- KION brand, colors, typography, or which KION layout to pick. Escalate to `kion-pptx`, which layers brand on top of this skill.
- Word documents. MCP namespace `user-word`; skill `office-docx`.
- Excel charts as workbooks, formulas, or `.xlsx` / `.xlsm` files. MCP namespace `user-excel`; skill `office-xlsx`.
- The narrative or outline when the primary artifact is a document and the deck is only an export. Skill `tech-documentation` delegates the `.pptx` work here.

## Escalate to

| Trigger | Route to |
|---------|----------|
| KION, KION master template, on-brand KION slides, Aptos Display, KION colors | `kion-pptx` |
| Word, `.docx`, tracked changes | `office-docx` (`user-word`) |
| Excel workbook, spreadsheet chart, formula model | `office-xlsx` (`user-excel`) |
| Markdown-first report that should later export a deck | `tech-documentation` (this skill still runs the PowerPoint calls) |

## Escalation triggers

- "Use the KION template", "KION colors", "which KION layout".
- "Put this in Word" or "edit the docx".
- "Build the chart in Excel" or "update the workbook".
