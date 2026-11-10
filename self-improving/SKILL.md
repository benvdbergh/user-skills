---
name: self-improving
description: >-
  Patches skills followed in the current run when the user corrects the same
  gap more than once, or when many tool calls precede a shorter path that
  then works. Use after repeated corrections or a wasteful tool sequence,
  once that shorter path has been checked. Writes the golden path into those
  skills through skill-set optimize. Skips one-off corrections and runs where
  the efficient path is already in the skill.
metadata:
  version: 1.1.0
---

# self-improving

Meta-skill. It does not do the domain work. When a run is inefficient, it writes the shorter path back into the skills that run actually followed.

Authoring stays in **skill-set**. This skill decides whether a lesson from this run belongs in one of those skills. Bars and attribution rules are in [references/triage.md](references/triage.md). Boundaries are in [references/skill-escalation.md](references/skill-escalation.md).

The recognize / promote loop is adapted from [Kulaxyz/self-learning-skills](https://github.com/Kulaxyz/self-learning-skills). Harvest here is a patch to skills used in the run. It does not create skills, Cursor rules, or notes, and it does not wait for a "remember this" command.

<!-- Optimization: v1.1.0
  - Cues are repeated corrections and wasteful tool paths, not user save-commands.
  - Destination is only the skills followed in that run.
-->

## Cues

Both cues are about friction in this run. Act before the turn ends once the shorter path has been checked. Do not ask permission first. After a write, tell the user which skill changed and the one-line path it now takes.

- **Repeated correction.** The user corrects the same behavior a second time. The first correction is not a cue.
- **Wasteful tool path.** A string of similar lookups, reads, or retries runs, and a direct step then finishes the same job.

## Loop

- [ ] 1. **Name the skills this run followed.** A skill counts only if its `SKILL.md` or a workflow file under it was read and applied. Skills that were merely available do not count.
- [ ] 2. **Triage.** Read [references/triage.md](references/triage.md). Patch the skill whose instructions caused the detour, or skip.
- [ ] 3. **Promotion bar.** If the bar fails, skip. Do not write a tentative note.
- [ ] 4. **Distill the golden path** from this conversation: the short sequence that worked, the check, and the dead-end (the repeated correction, or the tool sequence that was longer than it needed to be).
- [ ] 5. **Patch** via skill-set `references/optimize.md`. Bump `metadata.version`. Keep the edit local to the missing or buried step.
- [ ] 6. **Index.** If `description` changed, run `skill-set/scripts/update_skill_index.py` on that skill's root. Add `--with-relationship-map` when `skill-set/maps/skill-relationships.json` is in that tree.
- [ ] 7. **Report** the path and a one-line summary.

## Secrets

Never write secret values. Record only where a secret lives (env var name, config file, secret manager, MCP tool).

## Frozen skills

Do not patch `skill-set` or `self-improving` from a harvest unless the user explicitly asked to change that skill.

## Workflow Routing

| Workflow | Trigger | File |
|----------|---------|------|
| **triage** | which skill in this run to patch, promotion bar | `references/triage.md` |
| **SkillEscalation** | scope boundary, delegation | `references/skill-escalation.md` |

## Examples

**Example 1: The same correction twice**

```
Cue: While art-feature is in use, the user corrects the same missing step a second time. The corrected sequence then checks out.
Actions:
1. art-feature was followed, and it does not already state that step.
2. Patch it through skill-set optimize. Record the rejected sequence under What didn't work.
Result: The next run of art-feature starts from the corrected step.
```

**Example 2: Too many tool calls**

```
Cue: search-company-knowledge is in use. Several searches and file reads run, then one fetch returns the page.
Actions:
1. The skill's first step is the search, which is what made the run long.
2. Patch that skill so the direct fetch is the first step when the page id is already known. Keep the search as the fallback.
Result: The next run does not rediscover the short path by exhausting the long one.
```

**Example 3: Skip**

```
Cue: One correction, or the skill already says the short path and it was skipped, or no skill was followed.
Actions:
1. Do not edit a skill. Do not create a new one.
Result: Nothing is written.
```
