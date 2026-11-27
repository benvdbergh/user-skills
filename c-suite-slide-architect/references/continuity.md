# Cross-slide continuity and the continuity ledger

**Related:** [../SKILL.md](../SKILL.md) · [visual-encoding.md](visual-encoding.md) · [visual-frameworks.md](visual-frameworks.md) · [../assets/continuity-ledger-template.md](../assets/continuity-ledger-template.md)

Load at G4. Continuity lets the executive scan each new slide in the same spatial zones. Without it, the executive must re-orient on each slide.

## Golden threads

| Thread | Rule |
|--------|------|
| Tracker (mini-map) | Put a small copy of the deck framework in the tracker zone (`C10–C12 / R1`). Highlight the active section. Show it on each content slide. |
| Progressive zoom | Show the full framework on the overview slide. On each detail slide, zoom into one block. Keep the block shape and color from the overview. |
| Color taxonomy | Lock each palette color to one business dimension or initiative. Use that color for that concept on each slide. |
| Icon legend | Lock each icon to one category. Do not reuse an icon for a different category. |
| Fixed zones | Keep the KPI strip, the decision box, and the footer in the same grid areas on each slide. |
| Shared numbers | Show the same metric with the same value, unit, and period on each slide. |

## Tracker forms

| Deck framework | Tracker form |
|----------------|--------------|
| Value chain | Row of small chevrons; the active chevron is filled |
| Foundation stack | Small layer stack; the active layer is filled |
| Bento grid or matrix | Small grid; the active cell is filled |
| Flywheel | Small ring; the active stage is filled |
| SCR storyline | Three dots or labels: Situation, Complication, Resolution |

Use the accent color for the active part. Use an outline for the other parts.

## Continuity ledger

The continuity ledger is a Markdown file that records the locked decisions of one deck. Later sessions read it, so new slides match the old slides.

### Where to save it

1. Save it next to the deck as `<deck-name>.continuity.md`.
2. If the deck has no file location yet, save it in the folder that the user names. If the user names no folder, keep it in chat.

### When to read, create, and update it

| Event | Action |
|-------|--------|
| Start of a deck task | Look for `<deck-name>.continuity.md`. If it exists, read it and follow it. |
| First deck slide with no ledger | Run G4. Create the ledger from the template. |
| A new color, icon, zone, or shared number | Add it to the ledger in the same step. |
| A changed action title | Update the storyline table. |
| The user changes a locked decision | Update the ledger. List the slides that must change. |

### Checks against the ledger

Before you complete a deck blueprint, check each slide:

1. Each color and icon has its ledger meaning.
2. Each fixed zone is in its ledger grid area.
3. Each shared number has its ledger value, unit, and period.
4. The tracker highlights the correct section.
5. The action titles still read as one argument.

## No-gos

- Do not change a locked meaning silently. Tell the user and update the ledger.
- Do not omit the tracker on a content slide of a deck with three or more sections.
