# coolify-ops — skill-set integration

Read this file when **coolify-ops** is active or attached.

## Load order

1. Upstream `coolify-ops/SKILL.md` and its `references/` (authoritative ops process and safety rules).
2. This sidecar: `skill-set/vendor/coolify-ops/skill-escalation.md` (ecosystem boundaries).
3. Optional: `skill-set/catalog/third-party-skills.json` for upstream URL and last sync.

## Local context

- The Coolify instance runs on the same machine as the agent; the CLI still talks to it over the REST API (context URL + token), not SSH.
- `scripts/gen-reference.sh` writes `references/_generated/` inside the submodule; upstream gitignores it, so it does not dirty the submodule.

## Upstream updates

From the skills root (`~/.claude/skills`):

```bash
git submodule update --remote coolify-ops
# Record new HEAD in catalog/third-party-skills.json -> last_synced_commit
```

## Lint expectations

Vendor profile (see `skill-set/references/vendor-skills.md`): upstream root `README.md`, `README.zh-CN.md`, `LICENSE`, `hero.svg`, and `.github/` are accepted exceptions. Folder name matches YAML `name`, so Y4 passes without waiver.
