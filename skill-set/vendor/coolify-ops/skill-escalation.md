# Skill escalation — coolify-ops (vendor)

Upstream skill: `coolify-ops` in folder `coolify-ops` (repo `hifizz/coolify-ops-skill`).  
Catalog: `skill-set/catalog/third-party-skills.json`.

## Owns

- Operating a self-hosted Coolify instance through the official `coolify` CLI (REST API + token, not SSH): deploy, redeploy, start/stop/restart, logs, deployment status.
- Coolify environment variables, domains, resource scaling, databases and backups, and resource creation (app / service / database / project).
- Coolify CLI install, context/token setup, and destructive-operation safety rules (upstream `references/safety-rules.md`).

## Does not own

- **CI/CD pipeline** design (GitHub Actions, required checks) that triggers deploys → `ci-cd-governance`.
- **Fixing application code** found while troubleshooting a failed build/runtime → `minimalist-coding`.
- **Deployment topology / platform architecture** decisions (hosting choice, service boundaries, NFRs) → `software-architecture`.
- **Runbooks or ops documentation** as the primary deliverable → `tech-documentation`.
- Host-level administration outside the Coolify API (SSH, OS, firewall/ufw, Docker daemon) — no skill owns this; handle directly with the user.

## Escalation paths

| Situation | Route to |
|-----------|----------|
| Deploy failure traced to application code | `minimalist-coding` |
| Automating deploys from CI / branch protection | `ci-cd-governance` |
| Choosing hosting topology or service layout | `software-architecture` |
| Writing an ops runbook for the Coolify setup | `tech-documentation` |
| Skill install, sync, index, or ecosystem boundaries | `skill-set` |

## Relationship map hints

- Complements `ci-cd-governance` (pipeline side) with the deploy-target side.
- Hands off code fixes to `minimalist-coding` after diagnosis.

## Notes for relationship analysis

Evidence for `skill-set/maps/skill-relationships.json` is maintained here so upstream pulls do not overwrite boundaries.
