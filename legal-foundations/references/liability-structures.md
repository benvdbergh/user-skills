# Liability Structures

**Related:** `../SKILL.md` · `contract-architecture.md` · `product-vs-service-distinction.md` · `citation-standard.md`

## When to load

Liability caps, indemnification, consequential/indirect loss exclusions, product vs service liability distinction, joint and several liability.

## Core concepts

### Product vs service liability (foundational distinction)

**Claim:** Product liability for defective products is strict (no fault required from the claimant) under EU product liability law; service liability generally requires proof of fault/negligence under national law.

| Field | Value |
|-------|-------|
| Legal basis | Directive (EU) 2024/2853 (Product Liability Directive — replaces 85/374/EEC) |
| Article / Section | General strict liability framework (see Dir. for defect-based liability) |
| Jurisdiction | EU |
| Confidence | High (principle); Medium (contractual allocation limits) |
| Verify at | https://eur-lex.europa.eu/eli/dir/2024/2853/oj/eng |

*Escalate product-type-specific PLD analysis to Layer 2 skills.*

### Liability caps (B2B)

**Claim:** There is no single EU-wide rule on B2B liability caps; enforceability depends on the governing law chosen (Rome I) and national contract law.

| Field | Value |
|-------|-------|
| Legal basis | Rome I Reg. 593/2008; national contract law |
| Article / Section | Rome I Art. 3 (choice of law); Art. 9 (overriding mandatory provisions) |
| Jurisdiction | EU — law-specific |
| Confidence | Medium |
| Verify at | https://eur-lex.europa.eu/eli/reg/2008/593/oj |

**Practical guidance (B2B):**

- Mutual caps negotiated between commercial parties are generally upheld in many EU jurisdictions
- Caps tied to contract value or fees paid are common but must be tested against governing law
- Caps that effectively deprive the contract of its essential obligation may be void under civil-law doctrines (e.g. French *clause abusive* concepts in B2B under specific circumstances)

### What cannot be excluded (common patterns)

**Claim (B2C):** Terms excluding or limiting seller liability for death or personal injury caused by the seller are presumed unfair and not binding on consumers.

| Field | Value |
|-------|-------|
| Legal basis | Council Directive 93/13/EEC |
| Article / Section | Annex, lit. (a) — grey list |
| Jurisdiction | EU (B2C) |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/dir/1993/13/oj/eng |

**Claim (B2B — national law):** Many Member States prohibit contractual exclusion of liability for intentional misconduct and gross negligence; fraud/dol typically cannot be excluded.

| Field | Value |
|-------|-------|
| Legal basis | National civil codes (e.g. German BGB § 276, French Code civil) |
| Article / Section | Varies by Member State |
| Jurisdiction | EU Member States |
| Confidence | High (principle); Medium (specific drafting) |
| Verify at | National legislation portals |

### Consequential / indirect loss exclusions

**Claim:** The label "consequential loss" or "indirect loss" has no settled meaning across all EU civil-law systems; enforceability depends on governing law and precise drafting.

| Field | Value |
|-------|-------|
| Legal basis | National contract law; Rome I choice of law |
| Article / Section | N/A — interpretive/drafting issue |
| Jurisdiction | EU (varies by Member State) |
| Confidence | Medium |
| Verify at | Secondary: law-firm guidance cross-border — verify against governing law |

**Drafting best practice:**

- Define excluded categories explicitly (loss of profit, loss of production, loss of data, business interruption)
- Avoid relying on "consequential" alone in civil-law jurisdictions
- Carve out fraud, gross negligence, and personal injury from exclusions where required
- Coordinate cap amount with insurance cover

### Indemnification

| Type | Typical use |
|------|-------------|
| **Unilateral** | One party indemnifies the other for specified third-party claims (often IP infringement) |
| **Mutual** | Each party indemnifies for its own breach, negligence, or IP violations |
| **Carve-outs** | Indemnity often excludes losses caused by the indemnified party's own misconduct |

**Claim:** Indemnity scope and enforceability are governed by the applicable law under Rome I; no EU harmonisation for B2B indemnities.

| Field | Value |
|-------|-------|
| Legal basis | Rome I; national contract law |
| Article / Section | Rome I Art. 3 |
| Jurisdiction | EU |
| Confidence | Medium |
| Verify at | https://eur-lex.europa.eu/eli/reg/2008/593/oj |

### Joint and several liability

**Claim:** Under EU product liability law, where multiple economic operators are liable for the same damage, the injured person may claim full compensation from any one of them; contribution between liable parties is a separate matter.

| Field | Value |
|-------|-------|
| Legal basis | Product Liability Directive (EU) 2024/2853 |
| Article / Section | Joint and several liability provisions (see current Dir. text) |
| Jurisdiction | EU |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/dir/2024/2853/oj/eng |

**Contractual mitigation:** Back-to-back indemnities and contribution clauses in supply chains; cannot eliminate mandatory PLD rights against manufacturers.

## Example (cited output)

**User question:** "Can we cap liability at 12 months' fees and exclude all consequential loss in a B2B German law contract?"

| Field | Value |
|-------|-------|
| Claim | A fee-based cap is common in B2B tech contracts under German law but must exclude mandatory non-excludable liabilities; "consequential loss" should be defined by category |
| Legal basis | German BGB (general contract law); Rome I if foreign parties |
| Article / Section | BGB §§ 276, 307 (unfair terms in B2C — not B2B standard terms in same way) |
| Jurisdiction | Germany / EU |
| Confidence | Medium |
| Verify at | https://www.gesetze-im-internet.de/bgb/ |

## No-gos

- Applying B2C unfair-terms rules to clearly negotiated B2B contracts without analysis
- Stating a liability cap is "always enforceable" without governing law
- Excluding product liability statutory rights in consumer contexts

## Further reading

- `prior-art.md` — Unfair Terms Directive, Rome I, PLD 2024
- `contract-architecture.md` — governing law selection
- Escalate hardware/software PLD depth to Layer 2 skills
