# Skill escalation — ponytail (vendor)

Upstream skill: `ponytail` in folder `ponytail` (junction to `ponytail-upstream/skills/ponytail`).  
Catalog: `skill-set/catalog/third-party-skills.json`.

## Owns

- Lazy/minimal coding mode during implementation: YAGNI ladder, stdlib-first, shortest diff, intensity levels (lite/full/ultra).
- Deliberate simplification markers (`ponytail:` comments) and when to leave validation/security/accessibility intact.

## Does not own

- **General coding workflow and Clean Architecture** standards → `minimalist-coding`.
- **Correctness/security/performance review** → `code-review-skill`.
- **Over-engineering-only review** → `ponytail-review` (satellite vendor skill).
- **Whole-repo bloat audit** → `ponytail-audit`.
- **Debt ledger from `ponytail:` markers** → `ponytail-debt`.
- **Benchmark scoreboard display** → `ponytail-gain`.
- **Command reference card** → `ponytail-help`.
- **Skill install, index, vendor sync** → `skill-set`.

## Escalation paths

| Situation | Route to |
|-----------|----------|
| User wants structured YAGNI/DDD coding process without lazy mode | `minimalist-coding` |
| User wants full PR review (correctness, security, perf) | `code-review-skill` |
| User wants complexity-only review on a diff | `ponytail-review` |
| User wants repo-wide over-engineering audit | `ponytail-audit` |
| User wants to track deferred shortcuts | `ponytail-debt` |

## Relationship map hints

- Overlaps `minimalist-coding` on minimalism—ponytail is behavioral mode; minimalist-coding is workflow/standards.
- Complements `code-review-skill` (correctness) with complexity-focused satellites.
