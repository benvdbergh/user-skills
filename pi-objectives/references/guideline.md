# PI Objectives guideline (embedded)

Related: `SKILL.md` · `draft-objectives.md` · `prior-art.md`

Self-contained rules for this skill. Do not look up wiki pages. Grounded in SAFe PI Objectives practice and the five-component writing formula (see `prior-art.md`).

## What PI Objectives are

Every team defines **up to 3** objectives per PI, to show what they will focus on.

They don't describe what we build — they describe the **value we create**: for a customer, for another team, for the business. Measurable, with a concrete target.

They are **not** the planned features of a team. They summarize business and technical goals the team (and the ART) intend to achieve, and are either **committed** or **uncommitted**.

Benefits of using them:

- Common language with business and technology stakeholders
- Near-term focus and vision
- Input to ART performance and the ART Predictability Measure
- Each team's contribution to business value made visible
- Dependencies that need coordination exposed

**Every team** writes PI Objectives. Enabling and platform teams create value by making feature teams faster, more independent, or more reliable — not by listing internal chores.

## Formulas

### Short form

> **[who]** has which **[measurable benefit]**, by what we do

### Expanded form (five components)

> **[Activity] + [Scope]** so that **[Beneficiary]** have **[User Value]** to **[Business Value]**

| Component | Answers |
|-----------|---------|
| Activity | What will we be doing? |
| Scope | Boundaries of the work |
| Beneficiary | Who receives the value? |
| User Value | Why it matters to them |
| Business Value | Why it matters to the business |

Both formulas describe the same thing. The short form is usually enough for a first draft; the five-component form is for pulling a vague draft apart.

## SMART

- **Specific** — intended outcome, concise and explicit (often starts with an action verb)
- **Measurable** — clear what "done well" means: descriptive, yes/no, quantitative, or a range
- **Achievable** — within the team's control and influence
- **Realistic** — factors the team cannot control are named; no happy-path assumptions
- **Time-bound** — within this PI (or sooner); scope accordingly

## Committed and uncommitted

Committing to and delivering short-term objectives builds trust. Uncertainty in R&D is real, so SAFe uses both committed and uncommitted objectives.

- **Committed:** the team is confident it can deliver within the PI; counts toward ART predictability.
- **Uncommitted:** planned and resourced, but the outcome is not certain. Not counted against the team in the ART predictability measure. Not a "maybe" the team ignores.

Typical reasons for uncommitted:

- Dependency on another team or supplier that cannot be guaranteed
- Little or no experience with this kind of work (spikes early in the PI may reduce uncertainty)
- Many critical objectives and the team already near full capacity

Use only a few uncommitted objectives (no more than 2–3), and only when the reasoning fits.

## Business Value and Actual Value

Business Owners **assign** Business Value. The team does not calculate it, negotiate it, or propose a score.

- **Business Value** = expected benefit at the start of the PI (typically 1–10 per objective)
- **Actual Value** = realized benefit at the end, after the System Demo — not negotiated

These numbers make the **outcome of an investment** transparent. They do not describe how the work was performed, and they are not a rating of craftsmanship or people.

Guiding principle: **Teams deliver output. Business Owners assess outcome.** The number is information, not a judgment.

Further rules:

- Value is assigned to **team PI objectives**, not to a feature and not to ART-level rollups as a substitute
- Business value is **not** equal to commitment or effort
- Enablers (infrastructure, environments, quality) often create **future** business value faster; BOs weigh that in the balance
- Incomplete work is not given consolation points; what was not achieved is reflected honestly in Actual Value
- If Business Owners cannot agree, the ART's Product Management can help judge — including for platform teams
- Recognition of effort belongs in leadership and team contexts; BV/AV are learning and steering instruments

When value ratings are treated as a score, teams optimize for perception. Honest assessment does not create defensive planning; blame does.

## Pre-planning checklist

- Is a customer or beneficiary explicitly named?
- Is there a measurable target (before → after or a concrete goal)?
- Does it describe outcome, not activity?
- Is it achievable within this PI?
- Did the team align on focus topics (up to 3)?

## Pattern rules (no specimen sentences)

A line **fails** if it is only a feature/ticket list, a vague quality claim, backlog clearing, a technology swap, or "reduce debt" with no amount and no impact.

A line **passes** only if a named beneficiary has a measurable change (or an equally concrete yes/no), the team can influence it in one PI, and a Business Owner could assign Business Value without decoding internal jargon.
