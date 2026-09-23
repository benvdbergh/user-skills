# Contract Architecture Principles

**Related:** `../SKILL.md` · `liability-structures.md` · `product-vs-service-distinction.md` · `citation-standard.md`

## When to load

Contract type selection, MSA/SOW/SLA/EULA hierarchy, privity in multi-party deployments, governing law for cross-border B2B deals.

## Core concepts

### Product sale vs service vs license

| Contract type | What transfers | Typical liability/warranty frame |
|---------------|----------------|----------------------------------|
| **Product sale** | Ownership or possession of goods | Sale of Goods Directive conformity; strict product liability may apply |
| **Service agreement** | Performance obligation | Negligence-based service liability; SLA metrics |
| **License** | Right to use IP/software; no ownership transfer | EULA terms; Digital Content Directive if standalone digital supply |

**Claim:** The legal character of a transaction (sale, service, or license) determines which liability and warranty regime applies.

| Field | Value |
|-------|-------|
| Legal basis | Directive (EU) 2019/771; Directive (EU) 2019/770; national contract law |
| Article / Section | Dir. 2019/771 scope (goods); Dir. 2019/770 scope (digital content/services) |
| Jurisdiction | EU |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/dir/2019/771/oj/eng · https://eur-lex.europa.eu/eli/dir/2019/770/oj/eng |

### Contract hierarchy

Typical B2B technology stack (precedence usually: specific document overrides general, subject to explicit precedence clause):

```
MSA (Master Services / Supply Agreement)
  └── SOW / Technical Specification (scope, deliverables)
        └── SLA (availability, response times)
              └── EULA / SaaS Terms (software use rights)
                    └── DPA (if personal data processed — GDPR Art. 28)
```

**Claim:** Conflicts between contract layers are resolved by express precedence clauses; absent those, courts look to specificity and the parties' commercial intent.

| Field | Value |
|-------|-------|
| Legal basis | National contract law (interpretation principles); Rome I where governing law selected |
| Article / Section | Rome I Reg. 593/2008 Art. 3 (party choice of law) |
| Jurisdiction | EU — national law via Rome I |
| Confidence | Medium |
| Verify at | https://eur-lex.europa.eu/eli/reg/2008/593/oj |

### Privity of contract

**Claim:** As a general principle in EU civil-law systems (relativity of contract), only parties to a contract acquire rights and obligations under it; a third party cannot be bound without consent.

| Field | Value |
|-------|-------|
| Legal basis | National contract law (e.g. German BGB, French Code civil); not harmonised at EU level for B2B |
| Article / Section | National codes — e.g. BGB § 328 (contract for benefit of third party) |
| Jurisdiction | EU Member States (national) |
| Confidence | High (principle); Medium (specific third-party rights vary) |
| Verify at | National civil code; Max Planck Encyclopaedia: https://max-eup2012.mpipriv.de/index.php/Contract_in_Favour_of_a_Third_Party |

**Practical impact for multi-party deployments:** Subcontractors are not automatically liable to the end customer unless a direct agreement, assignment, or statutory third-party right exists. Back-to-back subcontracting is a contractual mitigation, not a legal default.

**Claim:** The Consumer Rights Directive does not harmonise general privity or third-party contract rights; those remain governed by national law.

| Field | Value |
|-------|-------|
| Legal basis | Directive 2011/83/EU |
| Article / Section | Recital 56 (national contract law aspects not affected) |
| Jurisdiction | EU |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/dir/2011/83/oj |

### Governing law selection (cross-border B2B)

**Claim:** Parties to a cross-border contract may choose the law governing the whole or part of the contract.

| Field | Value |
|-------|-------|
| Legal basis | Regulation (EC) No 593/2008 (Rome I) |
| Article / Section | Art. 3(1) |
| Jurisdiction | EU |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/reg/2008/593/oj |

**Claim:** If all relevant elements are in one country but parties choose another country's law, mandatory provisions of that country cannot be derogated from by agreement.

| Field | Value |
|-------|-------|
| Legal basis | Rome I Regulation |
| Article / Section | Art. 3(3) |
| Jurisdiction | EU |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/reg/2008/593/oj |

**Claim:** In purely intra-EU situations, choosing non-Member-State law cannot circumvent mandatory EU law provisions that cannot be derogated from.

| Field | Value |
|-------|-------|
| Legal basis | Rome I Regulation |
| Article / Section | Art. 3(4) |
| Jurisdiction | EU |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/reg/2008/593/oj |

**Claim:** Absent party choice, the law of the country where the seller/service provider has habitual residence typically governs sales and service contracts.

| Field | Value |
|-------|-------|
| Legal basis | Rome I Regulation |
| Article / Section | Art. 4(1)(a)–(b) |
| Jurisdiction | EU |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=LEGISSUM:jl0006 |

### Common pitfalls

- Choosing a law with no connection to the transaction — may be challenged; enforcement practicalities differ
- Assuming governing law clause selects **forum** (courts) — law and jurisdiction are separate (Brussels Ia for EU jurisdiction)
- Using consumer-mandatory rules in B2B templates without checking whether B2C facts exist

## Frameworks / standards table

| Instrument | Role |
|------------|------|
| Rome I Reg. 593/2008 | Choice of applicable law for contractual obligations |
| Dir. 2019/771 | Consumer sale of goods (B2C conformity) |
| Dir. 2019/770 | Consumer digital content/services |
| Dir. 2011/83/EU | Consumer pre-contractual information (B2C) |
| National civil codes | B2B contract formation, privity, interpretation |

## No-gos

- Recommending a specific governing law without flagging enforcement and mandatory-rule risks
- Treating MSA + SOW as interchangeable without analysing what each governs
- Assuming subcontractors are in privity with the end customer

## Further reading

- `prior-art.md` — Rome I, Consumer Rights Directive EUR-Lex links
- `product-vs-service-distinction.md` — when sale vs service classification matters
