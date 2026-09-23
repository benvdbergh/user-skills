# ponytail — skill-set integration

Read this file when any **ponytail** vendor skill is active or attached.

## Monorepo layout

Upstream [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) ships six skills under `skills/`. This environment installs:

| Folder (skills root) | Upstream path |
|----------------------|---------------|
| `ponytail` | `ponytail-upstream/skills/ponytail` |
| `ponytail-audit` | `ponytail-upstream/skills/ponytail-audit` |
| `ponytail-debt` | `ponytail-upstream/skills/ponytail-debt` |
| `ponytail-gain` | `ponytail-upstream/skills/ponytail-gain` |
| `ponytail-help` | `ponytail-upstream/skills/ponytail-help` |
| `ponytail-review` | `ponytail-upstream/skills/ponytail-review` |

Top-level folders are **directory junctions** created by `skill-set/scripts/link-ponytail-vendor.ps1`. Do not edit upstream bodies in place for embedding—use sidecars under `skill-set/vendor/<folder>/`.

## Load order

1. Upstream `SKILL.md` for the active ponytail skill (authoritative behavior).
2. Sidecar `skill-set/vendor/<folder>/skill-escalation.md` (ecosystem boundaries).
3. Family boundaries: `skill-set/vendor/ponytail/skill-escalation.md` when routing between ponytail modes.
4. `skill-set/catalog/third-party-skills.json` for upstream URL and last sync.

## Fresh clone / submodule init

From the user skills root (`~/.claude/skills`):

```powershell
git submodule update --init ponytail-upstream
powershell -ExecutionPolicy Bypass -File skill-set/scripts/link-ponytail-vendor.ps1
python skill-set/scripts/update_skill_index.py -R
```

## Upstream updates

```powershell
git submodule update --remote ponytail-upstream
# Record new HEAD in catalog/third-party-skills.json -> last_synced_commit (all ponytail entries)
python skill-set/scripts/update_skill_index.py
```

Re-run `link-ponytail-vendor.ps1` only if junctions are missing (e.g. after manual folder deletion).

## Lint expectations

Vendor profile (see `skill-set/references/vendor-skills.md`): upstream layout and naming are accepted—do not canonicalize without maintaining a fork.
