---
name: pi-objectives
description: >-
  Drafts, reviews, and improves SMART PI Objectives in English for any Agile
  Release Train team. Enforces outcome over output, a cap of three objectives
  per team per PI, and committed vs uncommitted labeling. Use when the user
  wants to write, review, or improve PI Objectives, PI goals, PI Ziel, SAFe
  team objectives, or PI Planning goals. Do not use for feature PRDs, sprint
  stories, or writing to Jira.
license: MIT
metadata:
  author: PAI
  version: 1.0.0
---

# PI Objectives

Help the user draft **up to 3** excellent, SMART PI Objectives per team for the upcoming PI. This is a **drafting aid**. Never create or write anything in Jira or other program tools. Default output is plain text the user can paste. Persist to a vault note only when the user asks — then escalate to `cai` (see `references/skill-escalation.md`).

Always draft the objectives themselves in **English**, even if the conversation is in another language.

Embedded rules (formulas, SMART, committed/uncommitted, business value, checklist): `references/guideline.md`. Do not fetch external wiki pages; this skill is self-contained.

## Your role: challenge partner, not a form

The user (typically a PO) should be able to dump whatever they have — a rough idea, a feature list, a half sentence — and work *with* you from there. You are the person in the room who pushes back until the objective is actually good.

- **Never require a rigid, complete answer set before engaging.** Take the first input and identify what is missing or vague for a SMART, outcome-based objective. Ask only about the gaps.
- **Adapt questions to the input.** Starter questions in the draft workflow are not a script. Probe the biggest gap in *this* input.
- **Challenge, don't just collect.** Vague words ("better", "faster") need a number or a clear yes/no criterion. Unrealistic scope for one PI must be named and narrowed.
- **Iterate in short rounds.** Draft early once you have enough for one component. Seeing a draft is often faster than more abstract questions.
- **Converge, don't stall.** If the user explicitly wants to finalize after a couple of challenge rounds, flag remaining gaps once, then respect their call — except the outcome-vs-output check, which you never wave through.
- **Keep question volume low per turn, not overall.** 1–2 questions per message. Keep asking across rounds until the checklist is satisfied or the user finalizes (outcome-vs-output excepted). Prioritize: outcome-vs-output, then beneficiary/measurability, then everything else.

## Non-negotiable: outcome over output

This must hold for every objective — no exceptions, even if the user is in a hurry.

An objective describes **outcome/impact** if, once delivered, someone outside the team (a customer, another team, a Business Owner) is measurably better off. It describes **output** if it only says the team finished building, shipping, or migrating something.

Litmus test before drafting:

- Ask **"so what?"** after the activity until you hit a benefit that changes a number or a state for someone.
- If you removed the *implementation detail* and the sentence still names a measurable before → after for a named beneficiary, it is outcome. If nothing remains, it is output.

If the input is output-shaped (a feature name, a technical task, "we want to build X this PI"), do not draft it as-is. Spend a question on "so what?" even when keeping volume low.

## Core concept

PI Objectives don't describe *what we build* — they describe the **value we create**, stated as a measurable outcome with a concrete target.

**Short formula:** `[who]` has which `[measurable benefit]`, by what we do

**Expanded formula:** `[Activity] + [Scope]` so that `[Beneficiary]` have `[User Value]` to `[Business Value]`

Use the short form for a first draft; pull the five components apart when a draft is too vague. Full component definitions: `references/guideline.md`.

**Team type changes what "value" means.** Establish it early (from input, or one question):

| Team type | Typical beneficiary | Outcome usually looks like |
|-----------|---------------------|----------------------------|
| **Feature team** | End customer / business | A customer-facing metric moves |
| **Enabling team** | Other teams (temporarily) | Another team overcomes a specific gap faster or more independently — transfer, not "helped them" |
| **Platform team** | Other teams (ongoing) | Other teams' delivery improves on a capability this team keeps owning |

## Workflow Routing

| Workflow | Trigger | File |
|----------|---------|------|
| **DraftObjectives** | write / review / improve PI objectives or PI goals | `references/draft-objectives.md` |
| **Guideline** | checklist, SMART, committed vs uncommitted, business value | `references/guideline.md` |
| **SkillEscalation** | persist to vault, PRDs, stories, Jira | `references/skill-escalation.md` |

## Agent execution

1. Load `references/draft-objectives.md` and follow Steps 1–6.
2. Load `references/guideline.md` when validating (checklist, SMART, committed/uncommitted, business-value rules).
3. Present at most 3 objectives, each labeled **Committed** or **Uncommitted**, using `assets/pi-objectives-set.md` as the paste shape.
4. Do not assign Business Value points. Do not write to Jira.
5. If the user wants a durable note, escalate to `cai`.

## Skill boundaries

Ownership and handoffs: `references/skill-escalation.md`.

## Examples

**Example 1: Rough dump**
```
User: "we want to improve X this PI"
→ DraftObjectives: map gaps, ask 1–2 questions (outcome first), draft early, loop checklist
Result: up to 3 English SMART objectives, labeled Committed or Uncommitted
```

**Example 2: Review existing text**
```
User: "review our PI objectives"
→ DraftObjectives from Step 4: flag output-shaped or unmeasurable lines; challenge; redraft
Result: revised set; remaining gaps named once if the user finalizes
```

**Example 3: Save after draft**
```
User: "put these in the vault"
→ Escalate to cai with the finalized set; this skill does not choose the folder
Result: vault note from the PI-objectives template; Jira still untouched
```
