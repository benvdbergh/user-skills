---
name: legal-foundations
description: >-
  Provides universal EU-focused legal information and cited analysis for B2B
  technology businesses: contract architecture, liability structures, EULA
  fundamentals, GDPR data protection, and product-vs-service distinctions.
  Defines the evidence and citation standard used by all legal advisory skills.
  Use when the user asks general legal questions, contract principles, "is this
  legal", governing law selection, GDPR or DPA questions, foundational liability
  questions, EULA enforceability, or any question that does not clearly belong
  to a specific product type (hardware, software, or integrated systems). Does
  not provide legal advice; outputs are legal information for qualified counsel
  review on high-stakes decisions.
license: MIT
metadata:
  version: 1.0.0
  tier: user
---

# legal-foundations

Layer 1 universal legal foundation for technology businesses. Technology- and industry-agnostic. **EU primary jurisdiction**; UK secondary; other EMEA/US/APAC flagged Medium/Low with local counsel recommended.

## Legal information disclaimer

This skill provides **legal information and structured analysis**, not legal advice. On Medium or Low confidence findings, or before acting on high-stakes decisions, recommend review by qualified legal counsel in the relevant jurisdiction.

## When this skill applies

Load when the user asks about:

- Contract types, hierarchy, privity, or governing law
- Liability caps, indemnities, consequential loss exclusions
- EULA or clickwrap enforceability (B2B or B2C)
- GDPR controller/processor roles, DPAs, or international transfers
- Whether a transaction is a product sale or service
- General "is this legal" questions without a clear product-type context

Do **not** use for hardware conformity, software-specific regulation (AI Act, CRA), or integrated-system contract suites — escalate per `references/skill-escalation.md`.

## Agent execution steps

1. **Classify the question** — map to a topic in the workflow routing table below.
2. **Load the topic reference** — read only the file(s) needed for the question.
3. **Apply citation standard** — every legally consequential statement must use the format in `references/citation-standard.md`. If no verifiable source exists, flag as **unverified**.
4. **State jurisdiction and confidence** — default EU; note UK where post-Brexit divergence matters; flag non-EU as Medium/Low.
5. **Never present output as legal advice** — frame as information; recommend counsel where confidence is Medium/Low or facts are complex.
6. **Escalate when out of scope** — product-type-specific questions go to Layer 2 skills (see escalation reference).
7. **Optional verification** — use WebSearch or WebFetch to confirm EUR-Lex URLs or check for regulatory updates before citing stale sources.

## Workflow routing

| Workflow | Trigger phrases | Reference file |
|----------|-----------------|----------------|
| **Contract architecture** | "supply agreement", "MSA", "SOW", "contract hierarchy", "privity", "governing law", "choice of law" | `references/contract-architecture.md` |
| **Liability structures** | "liability cap", "indemnity", "consequential loss", "limitation of liability", "joint and several" | `references/liability-structures.md` |
| **EULA fundamentals** | "EULA", "clickwrap", "browsewrap", "license agreement", "terms of service" | `references/eula-fundamentals.md` |
| **GDPR & data protection** | "GDPR", "DPA", "controller", "processor", "personal data", "SCC", "data transfer" | `references/gdpr-data-protection.md` |
| **Product vs service** | "sale of goods", "digital content", "warranty", "conformity", "is this a product or service" | `references/product-vs-service-distinction.md` |
| **Citation standard** | (always — applies to every output) | `references/citation-standard.md` |
| **Prior art / sources** | "source", "EUR-Lex", "verify", regulatory update | `references/prior-art.md` |
| **Skill escalation** | scope boundary, delegation, product-specific law | `references/skill-escalation.md` |

## Topic map

| Topic | Key legal bases | Reference |
|-------|-----------------|-----------|
| Contract types & hierarchy | Rome I Reg. 593/2008; national contract law | `references/contract-architecture.md` |
| Governing law & privity | Rome I Art. 3–4; national privity rules | `references/contract-architecture.md` |
| Liability caps & exclusions | National contract law; Dir. 93/13/EEC (B2C); Rome I Art. 9 | `references/liability-structures.md` |
| EULA enforceability | CJEU case law; Consumer Rights Dir. 2011/83/EU (B2C) | `references/eula-fundamentals.md` |
| Controller/processor & DPA | GDPR Reg. 2016/679 Arts. 4, 28, 32 | `references/gdpr-data-protection.md` |
| Product vs digital content | Dir. 2019/771; Dir. 2019/770 | `references/product-vs-service-distinction.md` |
| Citation format | Architecture spec §A.6 | `references/citation-standard.md` |

## Jurisdictional scope

| Jurisdiction | Coverage |
|--------------|----------|
| European Union | Primary — High confidence where directive/regulation is clear |
| United Kingdom | Secondary — Medium-High; retained EU law and UK-specific rules |
| UAE / KSA / US / APAC | Flagged Medium/Low — local counsel recommended |

## Tooling

No MCP required. This is an information and analysis skill.

**Optional:** WebSearch and WebFetch for verifying EUR-Lex links, checking regulatory amendments, or confirming CJEU case references before citing.

## Examples

**Example 1 — Governing law for a cross-border B2B SaaS deal**

```
User: "We're a German vendor selling to a Dutch customer — can we choose English law?"
Actions:
1. Load references/contract-architecture.md (governing law section)
2. Apply citation standard to Rome I Art. 3 party autonomy and Art. 3(3)–(4) limitations
3. Note B2B context (no consumer mandatory protections unless B2C)
Result: Cited analysis of choice-of-law freedom, mandatory-rule carve-outs, and Medium confidence flags for enforcement practicalities
```

**Example 2 — Is a DPA required?**

```
User: "Our cloud provider processes employee data for our HR system — do we need a DPA?"
Actions:
1. Load references/gdpr-data-protection.md
2. Establish controller/processor relationship; cite GDPR Art. 28(3) mandatory clauses
3. List required DPA content with EUR-Lex verification links
Result: Yes — DPA required before processing; structured clause checklist with citations
```

**Example 3 — Liability cap in a B2B supply contract**

```
User: "Can we cap liability at the contract value and exclude consequential loss?"
Actions:
1. Load references/liability-structures.md
2. Distinguish B2B (national law governs enforceability) from B2C (Dir. 93/13/EEC)
3. Cite limits on excluding fraud, gross negligence, personal injury where applicable
Result: Cited analysis of cap mechanics, consequential-loss drafting risks, and governing-law dependency
```

## Escalation and boundaries

See `references/skill-escalation.md` for ownership, non-goals, and handoffs to Layer 2 skills:

- `machinery-product-legal` (Ai-Vault project skill)
- `software-product-legal` (Ai-Vault project skill)
- `integrated-systems-legal` (Ai-Vault project skill)
