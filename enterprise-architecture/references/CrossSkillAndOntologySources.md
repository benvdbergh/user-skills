# Cross-skill and graph schema sources

This global skill ships **human-readable** ontology documentation in `references/ontology-v1.md`. It does **not** ship machine-readable graph DDL.

## When Ai-Vault / CAI `cai` skill is available

Load these from the **project** skill **`cai`** (under the vault’s `.claude/skills/cai/`):

| Need | File (under that skill) |
|------|-------------------------|
| Machine graph schema (node/rel tables) | `assets/schema/cai-graph-schema.cypher` |
| ArchiMate → domain type bridge | `references/identifiers/archimate-mapping.md` |
| Entity ID prefixes and conventions | `references/identifiers/entity-id-format.md` |
| Resolving IDs and duplicates against the graph | `references/kuzu-mcp-guide.md` |
| Compile proposals into an update package | `references/workflows/propose-model-update.md` |
| Human validation before Kuzu writes | `references/workflows/validate-and-apply.md` |

**Order of work:** Run **`enterprise-architecture`** workflows (classify → extract → propose relationships → gaps/quality). Then use **`cai`** for packages, validation, and MCP apply — that skill owns KuzuDB and the graph schema.

> **Note:** Legacy `ontology-v1.json` was removed. Use `cai-graph-schema.cypher` for allowed node labels and relationship tables; use `ontology-v1.md` here for ArchiMate semantics only.

## When `cai` is not in the workspace

- Use **`references/ontology-v1.md`** here for type and relationship semantics.
- Treat extraction output as **proposals** only; flag that no machine schema was loaded if the user needs strict validation.
- Do not assume Kuzu or MCP; prefer diagram-ready graph slices and the **`diagram`** skill.

## Solution-level technical architecture (product / system)

For **implementation-oriented** decision docs, readiness checks, and lean topology research — not ArchiMate enterprise metamodel operations — use the **`software-architecture`** skill.
