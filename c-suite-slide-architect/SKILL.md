---
name: c-suite-slide-architect
description: >-
  Designs consultant-grade, information-dense C-suite slides: action titles,
  slide blueprints, zone copy, and grid layouts for a 60-second executive scan.
  Covers OpenDesign grids, Bento grids, merged spanning cells, value chains,
  swimlanes, foundation stacks, flywheels, and cross-slide continuity. Reviews
  an existing slide or deck and applies the same rules. Offers a layout mockup
  when an image model is available, layout options, a continuity ledger for
  decks, and a build handoff. Does not write .pptx or HTML files; a build skill
  does that. Use when the user asks for an executive overview, board summary,
  ExCo update, dashboard slide, strategy slide, slide blueprint, or an
  executive slide review.
license: MIT
metadata:
  author: vandenbb
  version: 1.0.0
  scope: global
---

# c-suite-slide-architect

Designs C-suite slides that an executive can scan in 60 seconds. Each structure, merged cell, icon, and tracker carries one fixed meaning. The executive sees hierarchy, overlap, dependencies, and the required decision at a glance.

Skill category: **Document & Asset Creation**. The deliverable is a slide blueprint. Other skills build the file (see gate G5).

## Rules that always apply

1. Give each slide one message. The action title states that message.
2. Do not invent numbers, names, or dates. Write a visible placeholder such as `[X%]` and list it under *Open data requests*.
3. Do not generate an image unless the user accepted a mockup in this run.
4. Give each color, icon, and merge one meaning. Keep that meaning on every slide of the deck.
5. Ask only for facts that the content and the context do not show. Put all questions of one gate into one form.

Use a structured question tool when one is available (in Cursor: `AskQuestion`). If no such tool is available, ask in chat. Put the recommended option first and mark it "(Recommended)".

## Modes

| Mode | Use when | Workflow |
|------|----------|----------|
| **Create** | The user gives content, an update, or a topic | Create workflow |
| **Review** | The user gives an existing slide, deck, screenshot, or `.pptx` file | Review workflow |

If the mode is not clear, ask one question.

## Interaction gates

| Gate | Purpose | Run when | Skip when |
|------|---------|----------|-----------|
| **G1 Intake** | Get the missing facts | Start of each run | The context gives all facts |
| **G2 Mockup offer** | Show a low-fidelity layout image before the full blueprint | An image tool is available | No image tool, or the user declined in this run |
| **G3 Layout options** | Let the user choose the framework | Two or more frameworks fit the story | One framework clearly fits |
| **G4 Continuity ledger** | Lock colors, icons, zones, and shared numbers | A deck, or a slide in an existing series | One standalone slide |
| **G5 Build handoff** | Build the file | The blueprint is complete | Never skip; G1 can preset the answer |

### G1 Intake

Ask only the questions that the context does not answer. Use one form with five questions or fewer.

| Question | Options | Default if no answer |
|----------|---------|----------------------|
| Purpose | Decision needed; Status update; Strategy alignment; Investment approval | Status update |
| Audience | CEO and ExCo; Board; Business-unit leads; Mixed | CEO and ExCo |
| Use | Presented live (60-second scan); Pre-read; Both | Presented live |
| Scope | Single slide; Deck; Revise an existing slide or deck | Infer from the content |
| Output target | Blueprint only; PowerPoint; PowerPoint with a brand template; HTML deck | Blueprint only |

When an image tool is available, add the G2 question to the same form.

If the purpose is "Decision needed" and the decision is not clear, ask for it in chat. Do not guess the decision.

### G2 Mockup offer

Ask: "Make a low-fidelity mockup image of the layout first, before the full blueprint?" Options: "Yes (Recommended)" and "No, text blueprint only".

In Review mode, say in the question that the slide screenshot goes to the image model.

A "yes" covers one mockup per G3 option (three or fewer) and two revision rounds. Ask again before you generate more images. Follow `references/mockups.md` for the prompt pattern, privacy, and limits.

### G3 Layout options

Show two or three frameworks. For each framework, give the name, one line on why it fits the story shape, and one tradeoff. If G2 is "yes", generate one mockup for each option in the same style. The user picks one option or a hybrid.

### G4 Continuity ledger

Look for a ledger next to the deck (`<deck-name>.continuity.md`). If a ledger exists, load it and follow it. Do not ask.

If no ledger exists, ask: "Save a continuity ledger next to the deck?" Options: "Save as file (Recommended)" and "Keep in chat only". Use `references/continuity.md` and `assets/continuity-ledger-template.md`.

### G5 Build handoff

Offer only the targets whose skill is available:

| Option | Skill to load |
|--------|---------------|
| Blueprint only | None |
| PowerPoint | `office-pptx` |
| PowerPoint with a brand template | The brand skill (for KION: `kion-pptx`) with `office-pptx` |
| HTML deck | `slides` |

Give the build skill the blueprint, the zone map, and the ledger. Then follow that skill. In Review mode, the PowerPoint option edits a copy (`save_as`) unless the user asks to overwrite the original.

## Create workflow

1. Check the tools once. Find out if an image tool and the `user-powerpoint` namespace are available. Do not assume either.
2. Run G1. Add the G2 question to the same form when an image tool is available. For a deck, look for an existing ledger now and load it.
3. Write the narrative: action title, SCR arc, and pyramid. For a deck, write all action titles first. Read them in sequence as one argument. Load `references/narrative.md`.
4. Choose the framework and the grid with `references/visual-frameworks.md`. If two or more frameworks fit, run G3.
5. If G2 is "yes" and G3 did not show the chosen framework, generate its mockup. Ask for changes and apply them.
6. Write the slide blueprint with `assets/blueprint-template.md`. Encode status and category with `references/visual-encoding.md`.
7. For a deck with no ledger, run G4. Make sure that colors, icons, zones, and shared numbers agree with the ledger.
8. Check the blueprint against the gotchas checklist. Fix each failure.
9. Run G5.

## Review workflow

1. Get the slide:
   - `.pptx` file: open it with `manage_presentation` (`action=open`). Run `slide_snapshot` with `include_screenshot` true for each target slide. Read the PNG.
   - Image or PDF page: read the file.
   - Pasted text: use it as given.
   - If `user-powerpoint` is not available, ask for a screenshot or the slide text.
2. Run G1 for the missing facts only. Purpose and audience are the most important. For a deck, look for an existing ledger and load it.
3. Score the slide with `references/review-rubric.md`. Report what works, the findings by severity, and the two fixes with the most effect.
4. Ask which fixes to apply. Options: "All blockers and majors (Recommended)", "All findings", "Let me pick", and "None, report only".
5. Write the revised slide blueprint. Add a change table with zone, before, and after.
6. Run G2 as an "after" mockup. Use the slide screenshot as the reference image.
7. For a deck with no ledger, run G4.
8. Run G5. To change the deck file, load `office-pptx` and save to a new file.

## Gotchas checklist

- [ ] The title states a claim and its business impact, not a topic.
- [ ] The body proves each part of the title.
- [ ] Each icon has a category, status, or flow role. Remove all other icons.
- [ ] Each merge shows real overlap, shared ownership, or hierarchy.
- [ ] Cells hold bold lead-ins, metrics, and status marks, not full sentences.
- [ ] Each deck slide shows the tracker. Each color keeps its ledger meaning.
- [ ] Each placeholder is listed under *Open data requests*.
- [ ] Each RAG color also has a letter or a shape.

## Topic map

| Topic | File | Load at |
|-------|------|---------|
| Action titles, SCR, pyramid, title tests | `references/narrative.md` | Create step 3, Review step 3 |
| Grid, zones, frameworks, merges, density | `references/visual-frameworks.md` | Create step 4, G3 |
| RAG, Harvey balls, deltas, icons, decision box, copy | `references/visual-encoding.md` | Create step 6 |
| Tracker, color lock, ledger rules | `references/continuity.md` | G4 |
| Rubric, severity, apply rules | `references/review-rubric.md` | Review steps 3 to 5 |
| Mockup prompts, privacy, limits | `references/mockups.md` | G2, G3 |
| Blueprint template | `assets/blueprint-template.md` | Create step 6, Review step 5 |
| Ledger template | `assets/continuity-ledger-template.md` | G4 |

## Workflow Routing

| Workflow | Trigger | File |
|----------|---------|------|
| **Create** | "board summary slide", "executive overview", "slide blueprint", "strategy slide", "one-page dashboard" | Create workflow (above) |
| **Review** | "review this slide", "make this slide executive-ready", "apply these concepts to slide 4" | Review workflow; `references/review-rubric.md` |
| **Mockup** | "mockup", "show me what it looks like", "sketch the layout" | `references/mockups.md` |
| **Continuity** | "keep the deck consistent", "mini-map", "tracker", "color taxonomy" | `references/continuity.md` |
| **SkillEscalation** | build the file, brand template, charts from data, research for numbers | `references/skill-escalation.md` |

## MCP Dependencies

- **Server:** config key `powerpoint`, Cursor namespace `user-powerpoint`. Windows with Microsoft PowerPoint.
- **Tools used here (read only):** `manage_presentation` (`action=open`), `slide_snapshot`.
- **Writes:** none in this skill. `office-pptx` owns all writes and their safety policy.
- **Built-in tools (not MCP):** an image tool (in Cursor: `GenerateImage`) and a question tool (in Cursor: `AskQuestion`).

Run `GetDynamicTools` on `user-powerpoint` before the first call. Follow the live schema.

## Tool Usage Mapping

| Workflow step | Tool | Purpose | Safety level |
|---------------|------|---------|--------------|
| G1 to G5 | `AskQuestion` | Ask the gate questions | Safe |
| Review step 1 | `manage_presentation` `action=open` | Open the deck | Safe |
| Review step 1 | `slide_snapshot` `include_screenshot=true` | Read the slide text and screenshot | Safe |
| G2, G3 | `GenerateImage` | Low-fidelity layout mockup | Requires Confirmation (the G2 "yes") |
| G5 | Load `office-pptx`, `kion-pptx`, or `slides` | Build or change the file | Follow that skill |

## Tool Safety Policy

- **Safe:** gate questions, opening a deck, `slide_snapshot`, and reading images.
- **Requires Confirmation:**
  - each image generation outside the G2 "yes"
  - real names, figures, or confidential labels in an image prompt
  - a slide screenshot as a reference image
- **Never:** writing to a `.pptx` file from this skill; overwriting the user's original deck without a request; inventing figures to fill a zone.

## Examples

**Example 1: Board slide from an operations update, with a mockup**

```
User: "Turn these Q3 site numbers into a one-slide board summary."
Actions:
1. G1 form: purpose, use, output target, plus the G2 mockup question. User picks
   Decision needed, Presented live, Blueprint only, and Yes to the mockup.
2. Writes the action title: "Two sites cause 70% of unplanned downtime; approve the
   [EUR X M] retrofit by Q1".
3. One framework fits (Bento grid sized by downtime cost). Skips G3.
4. Generates one 16:9 mockup with placeholder labels. User asks for a larger KPI strip.
5. Writes the blueprint with zone map, RAG letters, decision box, open data requests.
6. G5: user keeps "Blueprint only".
Result: blueprint plus mockup; placeholders listed for the finance team.
```

**Example 2: Six-slide strategy deck on a brand template**

```
User: "Build a 6-slide ExCo deck on our platform strategy, KION template."
Actions:
1. G1 confirms Deck, Strategy alignment, PowerPoint with a brand template.
2. Writes six action titles and checks that they read as one argument.
3. G3 for the overview slide: foundation stack (Recommended) or merged matrix.
   User picks the foundation stack.
4. G4: no ledger exists. User saves platform-strategy.continuity.md.
5. Writes six blueprints. Each slide has the tracker and the locked colors.
6. G5: loads kion-pptx and office-pptx and passes blueprints, zone maps, and ledger.
Result: on-brand deck built from the blueprints, with a reusable ledger.
```

**Example 3: Review an existing slide and apply the concepts**

```
User: "Review slide 4 of q3-ops.pptx and fix it."
Actions:
1. Opens the deck and runs slide_snapshot on slide 4 with a screenshot.
2. Rubric: topic title "Q3 Operations" (blocker), prose in cells (major),
   decorative icons (minor). Top two fixes: action title, telegraphic cells.
3. User picks "All blockers and majors".
4. Writes the revised blueprint with a before/after change table.
5. G2: user accepts an "after" mockup. Uses the screenshot as the reference image.
6. G5: loads office-pptx, applies the changes, saves as q3-ops-v2.pptx.
Result: revised slide in a new file; the original deck is unchanged.
```

## Troubleshooting

| Problem | Action |
|---------|--------|
| No image tool | Skip G2 and G3 mockups. Tell the user in one line. |
| `user-powerpoint` not available in Review mode | Ask for a screenshot, a PDF export, or the slide text. |
| Text in the mockup is garbled | This is a known limit. Keep labels to one to three words. The final copy lives in the blueprint. |
| No decision in the content | Ask for the decision. If the user has none, write a status title and leave out the decision box. |
| The user wants a different framework after the blueprint | Go back to Create step 4. Keep the action title if it still holds. |

## Skill Boundaries

Ownership and handoffs are in `references/skill-escalation.md`.
