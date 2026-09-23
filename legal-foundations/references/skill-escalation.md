# Skill escalation — legal-foundations

**Related:** `../SKILL.md`

## Owns

- **Universal legal principles** applicable to any B2B technology business (contract architecture, liability structures, EULA fundamentals, GDPR foundations, product-vs-service distinction)
- **Citation standard** (§A.6) used by all legal advisory skills in the architecture
- **Jurisdictional framing** — EU primary, UK secondary, others flagged Medium/Low
- **General legal information** — not product-type-specific regulatory analysis

## Does not own

- **Physical product / machinery law** — CE marking, Machinery Regulation, hardware supply contracts, product liability for physical goods → `machinery-product-legal`
- **Software-specific regulation** — AI Act, Cyber Resilience Act, software PLD analysis, SaaS licensing depth → `software-product-legal`
- **Integrated hardware + software systems** — regulatory stacking, system integrator liability, hybrid contract architecture, document review mode → `integrated-systems-legal`
- **Legal advice or binding opinions** — outputs are information; qualified counsel must review high-stakes decisions
- **Contract drafting or template generation** — may analyse principles and gaps; does not produce final contract text
- **Non-EU local law depth** — UAE, KSA, US, APAC flagged; local counsel required
- **Sector overlays** — pharma GxP, food safety, hazardous goods (future extensions)

## Escalation to Layer 2 skills

These are **project-level skills** in Ai-Vault. Escalate when the question clearly involves:

| Trigger | Escalate to | Location |
|---------|-------------|----------|
| CE marking, machinery conformity, hardware supply, FAT/SAT, OEM/integrator hardware models | `machinery-product-legal` | Ai-Vault `.claude/skills/` |
| AI Act, CRA, software EULA depth, SaaS terms, global software deployment, software IP | `software-product-legal` | Ai-Vault `.claude/skills/` |
| Combined hardware + software, system integrator vs seller, hybrid contract suites, document review | `integrated-systems-legal` | Ai-Vault `.claude/skills/` |

Layer 2 skills **reference this skill** for foundational principles and citation standard — do not duplicate Layer 1 content in Layer 2 outputs.

## Suggested handoffs (non-legal)

| Adjacent need | Skill or owner |
|---------------|----------------|
| Technical architecture, APIs, system design | `software-architecture` |
| Enterprise modelling, ArchiMate | `enterprise-architecture` |
| Branded legal-adjacent documents (Word/PDF) | `office-docx`, `kion-docx` (vault) |
| Internal company policy search | `search-company-knowledge` (vault) |

## Boundary examples

| Question | Route |
|----------|-------|
| "What is privity of contract?" | **Stay** — `contract-architecture.md` |
| "Does our AGV need CE marking under the Machinery Regulation?" | **Escalate** — `machinery-product-legal` |
| "Is our warehouse AI high-risk under the AI Act?" | **Escalate** — `software-product-legal` |
| "Review our full contract suite for an integrated WMS deployment" | **Escalate** — `integrated-systems-legal` |
| "Do we need a DPA with our cloud HR vendor?" | **Stay** — `gdpr-data-protection.md` |
