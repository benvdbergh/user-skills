# Draft PI Objectives

Related: `SKILL.md` · `guideline.md` · `skill-escalation.md`

Run this process **per objective/topic**. Cap: **3 objectives per team per PI**.

## Step 1: Take the input, spot the gaps

Map whatever the user opens with onto:

- **Scope** — which topic/area?
- **Team and team type** — Feature, Enabling, or Platform? (Changes what "value" means.)
- **Beneficiary** — customer, another team, or the business?
- **Goal, in the user's own words**
- **Success signal** — seed for the measurable target
- **Baseline** — current state/metric, if known
- **Committed or Uncommitted** — confident, or real uncertainty (dependency, no prior experience, capacity risk)?
- **Outcome vs output** — always resolve this one, even if you skip others

If the opening is thin, ask only the 1–2 questions that close the biggest gaps. Possible starters (not a script):

1. Which topic/area is this about?
2. Which team, and what type (Feature, Enabling, Platform)?
3. What goal should be achieved, in your own words?
4. How will we know we were successful?

Prefer a more useful question when the input suggests one (who else is affected, what happens if this PI is skipped, is this bigger than one PI). Don't re-ask anything already stated. Confirm instead. Ask in the user's language; only the drafted objective must be English.

## Step 2: Push until it's measurable

Keep challenging until the formula is concrete enough to draft:

- Qualitative success ("feels faster") → number, percentage, or clear yes/no
- No baseline → ask; "from X to Y" is stronger than a bare target
- Missing beneficiary → name them
- Activity with no benefit → "so that…?" until value appears
- Scope too large for one PI → flag and narrow

You don't need every field before drafting. Once you have enough for one plausible version, go to Step 3.

## Step 3: Draft using the formula

Write each objective as a **single plain-language sentence** using the short formula. Avoid jargon and internal technical detail — a Business Owner with no technical background must understand it.

This draft is intermediate. Treat Steps 2 → 3 → 4 as a loop: draft, validate, ask about the next gap, redraft. No cap on rounds; only on questions per turn.

Paste shape: `assets/pi-objectives-set.md`.

## Step 4: Validate against the checklist

Before presenting a draft as final, check it yourself. **Outcome, not output** is non-negotiable — never present a draft that fails it. The rest are strong defaults; flag failures, but the user may consciously accept a tradeoff on those if they insist.

- [ ] **Outcome, not output** — removing the implementation detail still leaves a measurable benefit for a named beneficiary
- [ ] Customer or beneficiary explicitly named
- [ ] Measurable target (before → after or concrete goal)
- [ ] Achievable within this PI
- [ ] SMART: Specific, Measurable, Achievable, Realistic (no happy-path assumptions), Time-bound
- [ ] Scoped to what the team controls or influences
- [ ] Whole set stays at most 3 objectives

If a draft fails a check, say which one and revise with the user. Don't silently patch.

## Step 5: Sanity-check against known patterns

**Reject (output / vague / no value):**

- A list of features or tickets as the objective
- A quality word with no target (performance, optimize, improve)
- Clearing a backlog as the goal
- A technology or framework change with no stated benefit
- "Reduce technical debt" with no amount and no impact

**Accept only when** a named beneficiary has a measurable before → after (or an equally concrete yes/no), scoped to one PI, in language a Business Owner can score.

## Step 6: Present the final set

Present up to 3 objectives, each labeled **Committed** or **Uncommitted**.

Remind when relevant:

- Business Value points are assigned by Business Owners — never propose a point value.
- Uncommitted is for low confidence (external dependency, little experience, or capacity already near full). Recommend no more than 2–3 uncommitted objectives, and only when that reasoning fits. Uncommitted work is still planned and resourced.
