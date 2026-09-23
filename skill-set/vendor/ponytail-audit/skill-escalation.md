# Skill escalation — ponytail-audit (vendor)

Upstream: `ponytail-audit` → `ponytail-upstream/skills/ponytail-audit`.  
Family boundaries: `skill-set/vendor/ponytail/skill-escalation.md`.

## Owns

- Whole-repo over-engineering audit (ranked delete/stdlib/native/yagni/shrink findings).
- One-shot report; does not apply fixes.

## Does not own

- **Diff-scoped complexity review** → `ponytail-review`.
- **Correctness/security/performance review** → `code-review-skill`.
- **Implementing deletions/refactors** → `minimalist-coding` or active `ponytail` mode.
- **Vendor install/sync** → `skill-set`.

## Escalation paths

| Situation | Route to |
|-----------|----------|
| Review only changed files | `ponytail-review` |
| Full PR quality review | `code-review-skill` |
| Apply simplifications | `ponytail` or `minimalist-coding` |
