# Visual frameworks, grid, and density

**Related:** [../SKILL.md](../SKILL.md) · [narrative.md](narrative.md) · [visual-encoding.md](visual-encoding.md) · [continuity.md](continuity.md) · [mockups.md](mockups.md)

Load at Create step 4 and at G3. Choose the framework from the story shape, not from taste.

## Grid and zones

Use a 12-column by 8-row grid on a 16:9 slide. Name grid areas as `C<from>–C<to> / R<from>–R<to>`. Example: `C1–C9 / R3–R7`.

| Zone | Default area | Content |
|------|--------------|---------|
| Title band | `C1–C9 / R1` | Action title and an optional kicker line |
| Tracker | `C10–C12 / R1` | Mini-map of the deck framework, active section highlighted |
| KPI strip | `C1–C12 / R2` | Three to five KPI tiles (optional) |
| Body | `C1–C12 / R3–R7` | The framework |
| Decision box | `C10–C12 / R3–R7` or `C1–C12 / R7` | The ask, recommendation, owner, and date |
| Footer | `C1–C12 / R8` | Source line, footnotes, page number |

When the decision box takes `C10–C12`, the body is `C1–C9 / R3–R7`.

OpenDesign Swiss International decks use a 16-column grid with hairline rules. Use 16 columns when the template uses 16. When a brand template has its own grid, use the template grid and map the zones to it.

## Density budgets

Starting budgets. Adjust them to the template and the font size.

| Use | Body words (no title, no footer) | Words per cell | Zones in the body |
|-----|----------------------------------|----------------|-------------------|
| Presented live (60-second scan) | 70 or fewer | 12 or fewer, plus one metric | 6 or fewer |
| Pre-read | 180 or fewer | 25 or fewer, plus metrics | 9 or fewer |

Do not go below the template minimum font size. If the template has no minimum, use 12 pt for presented slides and 10 pt for pre-reads.

## Framework selection

| Story shape | Framework |
|-------------|-----------|
| Parallel parts with different weight | Bento grid or MECE matrix |
| One element shared by several units | Matrix with horizontal merged cells |
| One owner or enabler across several stages | Matrix with vertical merged cells |
| Sequence with hand-offs and owners | Value chain with swimlanes |
| Layers that enable the layers above | Foundation stack |
| A loop where each stage feeds the next | Flywheel |
| One main structure plus one special relation | Hybrid: a non-grid module inside one grid cell |

If two or more shapes fit, run G3 with the best two or three.

## Bento grid and MECE matrix

**Use when:** the parts are parallel and their weight differs.

1. Size each cell by strategic weight or financial impact. The largest cell holds the largest value.
2. Make the cells MECE: no overlap, no gaps.
3. Order the cells by priority in reading order: top-left to bottom-right.
4. Give each cell a bold lead-in, one metric, and one status mark.

**No-gos:** equal cells for unequal items; an "Other" cell that holds the main story.

## Merged spanning cells

**Use when:** overlap, shared ownership, or hierarchy is part of the story.

| Merge direction | Meaning | Examples |
|-----------------|---------|----------|
| Horizontal (across columns) | One element serves all spanned columns | Shared platform, governance layer, cross-unit bet |
| Vertical (across rows) | One owner or enabler covers all spanned rows | End-to-end ownership, foundational enabler |

1. Label the merged cell with the shared element and the units that share it.
2. Make sure that the merged content is true for each spanned row or column.
3. Give merged cells a neutral tint or a bracket so they read as a different layer.
4. Use three merged cells or fewer on one slide.

**No-gos:** merging for layout convenience; merging cells that only look similar.

## Value chain with swimlanes

**Use when:** the story is a sequence with hand-offs between owners.

1. Put three to seven chevrons from left to right. Label each chevron with a verb and a noun.
2. Add one swimlane row for each function or owner. Use five lanes or fewer on a presented slide.
3. In each lane cell, write the activity and one status mark.
4. Put a dependency gate (a diamond or a vertical bar) at each critical hand-off. Label the gate with its pass criterion.
5. Put milestone markers on a time axis with target dates.

**No-gos:** chevrons for steps that are not in sequence; lanes with no activity.

## Foundation stack

**Use when:** lower layers enable the layers above them.

1. Stack three to five layers from the bottom up. Example: data and security, then platforms and integration, then capabilities, then strategic initiatives.
2. Put spanning brackets at the side to show which upper items a layer serves.
3. Give each layer one status mark.
4. Put the callout on the weakest layer, because it limits all layers above it.

**No-gos:** a stack where the layers do not depend on each other.

## Flywheel

**Use when:** each stage feeds the next and the effect compounds.

1. Put the core outcome or capability in the center.
2. Put four to six stages around the core, clockwise, with arrows. Label each stage with a verb and a metric.
3. Mark friction or risk points on the arc between two stages. Use an icon and a short label.
4. Make sure that the last stage feeds the first stage.

**No-gos:** a circle for a linear process; a loop with no compounding effect.

## Hybrid

Put one non-grid module (for example, a small flywheel or chevron row) inside one grid cell. Use one non-grid module per slide or fewer.
