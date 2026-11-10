# Skill escalation — self-improving

## Owns

- Noticing repeated corrections and wasteful tool sequences in the current run.
- Choosing which skill followed in that run should receive the golden path.
- The promotion bar that blocks one-off and unverified edits.
- Routing the patch to skill-set optimize, then reporting the path.

## Does not own

- Creating skills, Cursor rules, or notes. If no skill followed in the run owns the lesson, skip.
- Skill structure, naming, lint, and index refresh → `skill-set`.
- The domain work that produced the lesson.
- Spoken requests to author or optimize a skill. Those are `skill-set` synthesize and optimize, triggered by the user, not by this loop.

## Escalation paths

| Situation | Route to |
|-----------|----------|
| Patch a skill this run followed | `skill-set` `references/optimize.md` |
| User explicitly asks to create or optimize a skill | `skill-set` synthesize or optimize, not this loop |
| Structural check after a write | `skill-set` `references/lint.md` |
| The original task is still unfinished | the domain skill already in use, after the harvest report |

## Relationship map hints

- `may_call_or_wrap` → `skill-set`. Patches go through skill-set optimize. This skill does not author skill structure on its own.
