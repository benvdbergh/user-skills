# Skill escalation — ponytail-review (vendor)

Upstream: `ponytail-review` → `ponytail-upstream/skills/ponytail-review`.  
Family boundaries: `skill-set/vendor/ponytail/skill-escalation.md`.

## Owns

- Diff-scoped review for over-engineering only (delete/stdlib/native/yagni/shrink tags).
- One-line findings; does not apply fixes.

## Does not own

- **Correctness, security, performance review** → `code-review-skill`.
- **Whole-repo audit** → `ponytail-audit`.
- **General maintainer PR process** → `repo-triage-pr-ops`.
- **Implementing simplifications** → `ponytail` or `minimalist-coding`.

## Escalation paths

| Situation | Route to |
|-----------|----------|
| User wants full quality review | `code-review-skill` |
| User wants entire codebase scanned | `ponytail-audit` |
| User wants fixes applied lazily | `ponytail` |

## Relationship map hints

- Complements `code-review-skill`: complexity vs correctness lenses.
- Specialized sibling of `ponytail-audit` (diff scope vs repo scope).
