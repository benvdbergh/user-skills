# Triage and promotion

Related: [../SKILL.md](../SKILL.md), [skill-escalation.md](skill-escalation.md).

Load this file when deciding whether a run's friction should change a skill.

## What counts as a skill used in this run

Include a skill only if this run read its `SKILL.md` or one of its workflow files and followed it. The user attaching a skill counts once that file has been read. Skills that sat unused in the catalog do not count.

## Destination

Patch **one** skill from that set: the one whose instructions sent the run down the long path or left out the step the user had to repeat.

| Situation | Action |
|-----------|--------|
| That skill does not already state the short path | **Patch** it via skill-set `references/optimize.md`, in the root where it already lives. |
| The short path is already in the skill and this run ignored it | **Skip.** Do not restate it. |
| The lesson is a one-off for this task (a single file, a single id, a preference that will not recur for this skill) | **Skip.** |
| No skill was followed | **Skip.** Do not create a skill, a Cursor rule, or a note. |
| Two skills each omitted a distinct step | Patch each for its own gap. Do not copy the same paragraph into both. |

Write the golden path into the workflow the run was executing: the ordered steps, when to use them, and a **What didn't work** note for the long path. Generalize. Leave out ids, paths, and answers that only mattered this time.

## Promotion bar

All three:

1. **Verified short path.** After the corrections or the extra tool calls, a shorter sequence finished the job. Record what the check was (the user accepted the result, a command exited clean, a page or record was the one asked for). "Seemed better" does not count.
2. **Named waste.** You can name what the long path did: the correction that had to be given twice, or the class of tool calls that a direct step replaces.
3. **Local edit.** The change adds or lifts that step in the skill that was followed. Follow optimize.md. Do not rewrite the skill.

A first correction is not enough. The cue is the second correction of the same behavior, or a tool sequence that repeated similar lookups before a direct step worked.

## No-gos

- Do not create a new skill, a `.cursor/rules/learned/` file, or a memory note from this loop.
- Do not treat "remember this" or "save this as a skill" as a cue. Those requests go to skill-set synthesize or optimize only when the user asks for that workflow by name.
- Do not write secret values. Point at env var names, config files, secret managers, or MCP tools.
- Do not patch `skill-set` or `self-improving` unless the user explicitly asked to change that skill.
- Do not store a one-line fact that will not change the next run of that skill.

## Prior art

| Source | Practice | Use here |
|--------|----------|----------|
| [Kulaxyz/self-learning-skills](https://github.com/Kulaxyz/self-learning-skills) | Promote only a verified path, keep the dead-end, never store secrets | Promotion bar and the "what didn't work" note |
| [Agent Skills](https://agentskills.io) | The body of a skill is what the next run follows | The patch lives in the skill this run already loaded, so the next run starts on the short path |
