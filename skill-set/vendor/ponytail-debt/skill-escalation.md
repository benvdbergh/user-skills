# Skill escalation — ponytail-debt (vendor)

Upstream: `ponytail-debt` → `ponytail-upstream/skills/ponytail-debt`.  
Family boundaries: `skill-set/vendor/ponytail/skill-escalation.md`.

## Owns

- Scanning and reporting `ponytail:` comment markers as a debt ledger.
- Optional export to a file when user asks (e.g. `PONYTAIL-DEBT.md`).

## Does not own

- **Creating ponytail markers during coding** → `ponytail`.
- **Finding uncaptured bloat** → `ponytail-audit`.
- **Implementing upgrade paths** → `minimalist-coding` / `ponytail`.

## Escalation paths

| Situation | Route to |
|-----------|----------|
| User wants to find cuttable code without markers | `ponytail-audit` |
| User wants lazy implementation mode | `ponytail` |
