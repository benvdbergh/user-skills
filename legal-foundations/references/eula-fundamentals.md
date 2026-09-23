# EULA Fundamentals

**Related:** `../SKILL.md` · `contract-architecture.md` · `gdpr-data-protection.md` · `citation-standard.md`

## When to load

EULA vs ToS vs license agreement, clickwrap/browsewrap enforceability, mandatory clauses, what cannot be disclaimed under EU law, B2B vs B2C differences.

## Core concepts

### When an EULA is required vs advisable

| Situation | Legal requirement | Confidence |
|-----------|-------------------|------------|
| **Licensed software** (download/install) | Contractual licence terms strongly advisable; often industry standard | High |
| **SaaS access** | Terms of service / subscription agreement govern access | High |
| **Embedded software in goods** | Software use rights typically via EULA or incorporated supply terms | Medium |
| **B2C digital content** | Pre-contractual information + conformity rules under Dir. 2019/770 | High |

**Claim:** Standalone supply of digital content or digital services to consumers is governed by Directive (EU) 2019/770, which imposes conformity obligations independent of general EULA disclaimers.

| Field | Value |
|-------|-------|
| Legal basis | Directive (EU) 2019/770 |
| Article / Section | Arts. 7–9 (conformity, remedies) |
| Jurisdiction | EU (B2C) |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/dir/2019/770/oj/eng |

### Core EULA clauses

| Clause | Purpose |
|--------|---------|
| Licence grant | Scope, territory, duration, permitted users |
| Restrictions | No reverse engineering, sublicensing, circumvention |
| IP ownership | Licensor retains all IP; no implied assignment |
| Warranty disclaimer | Subject to mandatory consumer rights |
| Liability limitation | Subject to non-excludable liabilities |
| Termination | Breach, insolvency, convenience (if agreed) |
| Governing law / jurisdiction | Rome I choice; Brussels Ia for court jurisdiction |

### Enforceability: clickwrap vs browsewrap

**Claim:** Clickwrap (affirmative "I agree" action) provides stronger evidence of consent than browsewrap (terms linked in footer; use implies acceptance).

| Field | Value |
|-------|-------|
| Legal basis | National contract law (offer/acceptance); eIDAS for electronic forms |
| Article / Section | National civil codes; Reg. (EU) No 910/2014 (eIDAS) |
| Jurisdiction | EU |
| Confidence | High (principle) |
| Verify at | https://eur-lex.europa.eu/eli/reg/2014/910/oj |

**Claim (B2B):** The CJEU held that exclusive jurisdiction clauses in B2B click-wrap contracts can satisfy the "in writing" requirement for jurisdiction agreements.

| Field | Value |
|-------|-------|
| Legal basis | CJEU case law |
| Article / Section | Case C-322/14 (*El Majdoub* v *CarsOnTheWeb*) |
| Jurisdiction | EU |
| Confidence | High |
| Verify at | https://curia.europa.eu/juris/document/document.jsf?docid=165911 |

**Claim (B2C):** Consumer contracts have stricter pre-contractual information requirements; terms accessible only via hyperlink may not satisfy information duties for distance contracts.

| Field | Value |
|-------|-------|
| Legal basis | Directive 2011/83/EU; CJEU Case C-49/11 (*Content Services*) |
| Article / Section | Dir. 2011/83/EU Arts. 5–8 |
| Jurisdiction | EU (B2C) |
| Confidence | Medium (B2C click-through under current CRD) |
| Verify at | https://eur-lex.europa.eu/eli/dir/2011/83/oj · https://commission.europa.eu/system/files/2019-07/crd_guidance_en_0_updated_0.pdf |

### B2B vs B2C

| Dimension | B2B | B2C |
|-----------|-----|-----|
| Unfair terms control | Limited EU harmonisation; national law | Dir. 93/13/EEC applies |
| Jurisdiction clauses | Freer party autonomy (Brussels Ia) | Consumer forum protections |
| Warranty disclaimer | More negotiable | Mandatory conformity (Dir. 2019/770) |
| Clickwrap evidence | CJEU recognises for jurisdiction (C-322/14) | Stricter transparency required |

### What an EULA cannot disclaim (EU)

**Claim:** A contractual term excluding seller liability for death or personal injury to a consumer is presumed unfair.

| Field | Value |
|-------|-------|
| Legal basis | Directive 93/13/EEC |
| Article / Section | Annex lit. (a) |
| Jurisdiction | EU (B2C) |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/dir/1993/13/oj/eng |

**Claim:** Consumers have statutory remedies for lack of conformity of digital content; contractual disclaimers cannot override mandatory conformity rights.

| Field | Value |
|-------|-------|
| Legal basis | Directive (EU) 2019/770 |
| Article / Section | Arts. 7–14 |
| Jurisdiction | EU (B2C) |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/dir/2019/770/oj/eng |

### EULA vs Terms of Service vs Licence Agreement

| Document | Typical context |
|----------|-----------------|
| **EULA** | Software install/download; grants use rights |
| **Terms of Service (ToS)** | Website/platform access; broader acceptable-use rules |
| **SaaS Agreement** | Subscription, SLA, data handling, termination |
| **Enterprise Licence Agreement** | Negotiated B2B; volume, support, audit rights |

## Example (cited output)

**User question:** "Is our browsewrap footer link enough for enterprise customers?"

| Field | Value |
|-------|-------|
| Claim | For B2B, browsewrap is weaker evidence of assent; clickwrap or signed agreement preferred for material terms |
| Legal basis | National contract law; CJEU C-322/14 (B2B click-wrap accepted for jurisdiction) |
| Jurisdiction | EU |
| Confidence | Medium |
| Verify at | https://curia.europa.eu/juris/document/document.jsf?docid=165911 |

## No-gos

- Assuming US clickwrap case law applies identically in EU Member States
- Disclaiming all warranties in B2C without checking Dir. 2019/770 conformity duties
- Using browsewrap for material liability limitations without flagging enforceability risk

## Further reading

- `prior-art.md` — CJEU cases, Consumer Rights Directive, Digital Content Directive
- `gdpr-data-protection.md` — data clauses in SaaS/EULA
- Escalate software-specific EULA clauses to `software-product-legal`
