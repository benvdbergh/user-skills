# Review rubric and apply rules

**Related:** [../SKILL.md](../SKILL.md) · [narrative.md](narrative.md) · [visual-frameworks.md](visual-frameworks.md) · [visual-encoding.md](visual-encoding.md) · [continuity.md](continuity.md) · [mockups.md](mockups.md)

Load at Review steps 3 to 5. Review the user's slide against this rubric. Do not review it against your own preferred design.

## Severity

| Severity | Meaning |
|----------|---------|
| **Blocker** | The slide fails in the room: the executive misses the message, the proof, or the ask |
| **Major** | The slide slows the 60-second scan |
| **Minor** | Polish: the slide works, but it can be cleaner |

Mark a matter of taste as "Minor (taste)". Do not show it at the same level as a blocker.

## Rubric

| # | Dimension | Check | Default severity if it fails |
|---|-----------|-------|------------------------------|
| 1 | Action title | The title is a claim with impact, not a topic | Blocker |
| 2 | Vertical logic | The body proves each part of the title | Blocker |
| 3 | Ask | A decision slide shows the decision, owner, and date | Blocker |
| 4 | Data integrity | Each number has a source; numbers agree with the other slides | Blocker |
| 5 | One message | The slide makes one point | Major (split the slide) |
| 6 | Framework fit | The structure matches the story shape (`visual-frameworks.md`) | Major |
| 7 | Merges | Each merge shows real overlap; each shared element is merged | Major |
| 8 | Copy density | Cells are telegraphic and within the density budget | Major |
| 9 | Continuity | Tracker, colors, icons, and fixed zones follow the ledger | Major (deck only) |
| 10 | Encoding | Each icon and color has a role and a legend; RAG has letters | Minor |
| 11 | Legibility | Font size and contrast meet the minimums | Minor, or Major if text is not readable |

## Review report format

```markdown
## Review: <slide or deck name>

**Current title:** "<title>"
**Proposed title:** "<action title>"

### What works (keep)
- <two to four points>

### Findings
| # | Severity | Dimension | Finding | Fix |
|---|----------|-----------|---------|-----|

### Top two fixes
1. <fix with the most effect>
2. <second fix>
```

List what works before the findings. This prevents over-correction.

## Apply rules

1. Ask which fixes to apply (Review step 4).
2. Keep the author's facts, numbers, and brand. Do not change a number. Mark a doubtful number as an open data request.
3. Restructure the slide only when the rubric fails for framework fit or one message.
4. Write the revised blueprint with `assets/blueprint-template.md`.
5. Add a change table:

| Zone | Before | After | Finding # |
|------|--------|-------|-----------|

6. Offer the "after" mockup (G2). Use the original slide screenshot as the reference image.
7. Apply changes to a `.pptx` file only through `office-pptx`. Save to a new file unless the user asks to overwrite.

## Deck review

1. Read all titles first. Check horizontal logic (`narrative.md`).
2. Review each slide with the rubric.
3. Report deck-level findings first: storyline gaps, color drift, a missing tracker.
4. Give the two fixes with the most effect for the full deck, not for each slide.
