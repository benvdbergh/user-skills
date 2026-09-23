# GDPR & Data Protection Foundations

**Related:** `../SKILL.md` · `contract-architecture.md` · `eula-fundamentals.md` · `citation-standard.md`

## When to load

Controller vs processor, DPA requirements, GDPR Art. 28 mandatory clauses, data subject rights allocation, international transfers, whether operational/sensor data is personal data.

## Core concepts

### Controller vs processor

**Claim:** The controller determines the purposes and means of processing; the processor processes personal data on behalf of the controller.

| Field | Value |
|-------|-------|
| Legal basis | Regulation (EU) 2016/679 (GDPR) |
| Article / Section | Art. 4(7) (controller); Art. 4(8) (processor) |
| Jurisdiction | EU / EEA |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/reg/2016/679/oj/eng |

**Claim:** If a processor determines purposes and means of processing, it is treated as a controller for that processing.

| Field | Value |
|-------|-------|
| Legal basis | GDPR |
| Article / Section | Art. 28(10) |
| Jurisdiction | EU / EEA |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/reg/2016/679/oj/eng |

### When a DPA is legally required

**Claim:** Processing by a processor on behalf of a controller must be governed by a contract or other legal act binding the processor to the controller.

| Field | Value |
|-------|-------|
| Legal basis | GDPR |
| Article / Section | Art. 28(3) |
| Jurisdiction | EU / EEA |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/reg/2016/679/oj/eng |

**Claim:** The controller must use only processors providing sufficient guarantees to implement appropriate technical and organisational measures.

| Field | Value |
|-------|-------|
| Legal basis | GDPR |
| Article / Section | Art. 28(1) |
| Jurisdiction | EU / EEA |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/reg/2016/679/oj/eng |

**Trigger scenarios:** Cloud hosting, HR/payroll SaaS, analytics, managed services, any vendor processing personal data on your instructions.

### Mandatory DPA clauses (Art. 28(3))

The contract must set out: subject matter, duration, nature and purpose of processing, types of personal data, categories of data subjects, and obligations/rights of the controller.

The contract must stipulate that the processor will:

| # | Obligation | GDPR reference |
|---|------------|----------------|
| 1 | Process only on documented controller instructions | Art. 28(3)(a) |
| 2 | Ensure confidentiality of authorised persons | Art. 28(3)(b) |
| 3 | Implement Art. 32 security measures | Art. 28(3)(c) |
| 4 | Engage sub-processors only with authorisation; flow-down obligations | Art. 28(2)–(4) |
| 5 | Assist with data subject rights (Chapter III) | Art. 28(3)(e) |
| 6 | Assist with Arts. 32–36 compliance (security, DPIA, consultation, breach) | Art. 28(3)(f) |
| 7 | Delete or return data at end of services | Art. 28(3)(g) |
| 8 | Make available information for audits and inspections | Art. 28(3)(h) |

**Claim:** Each of the above is a mandatory minimum for controller-processor contracts under GDPR.

| Field | Value |
|-------|-------|
| Legal basis | GDPR |
| Article / Section | Art. 28(3) |
| Jurisdiction | EU / EEA |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/reg/2016/679/oj/eng |

**UK:** UK GDPR retains equivalent Art. 28 requirements — https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/accountability-and-governance/contracts-and-liabilities-between-controllers-and-processors-multi/what-needs-to-be-included-in-the-contract/

### Data subject rights — contractual allocation

**Claim:** The controller is responsible for responding to data subject requests; the processor must assist by appropriate technical and organisational measures.

| Field | Value |
|-------|-------|
| Legal basis | GDPR |
| Article / Section | Arts. 12–23 (rights); Art. 28(3)(e) (processor assistance) |
| Jurisdiction | EU / EEA |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/reg/2016/679/oj/eng |

Contractual allocation: DPA should specify response timelines, contact points, and cost allocation for assistance — but statutory responsibility remains with the controller.

### International data transfers

**Claim:** Transfers of personal data to third countries require an adequacy decision, appropriate safeguards (e.g. Standard Contractual Clauses), or a derogation.

| Field | Value |
|-------|-------|
| Legal basis | GDPR |
| Article / Section | Chapter V (Arts. 44–49) |
| Jurisdiction | EU / EEA |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/reg/2016/679/oj/eng |

**Current mechanisms:**

- **Adequacy decisions** — Commission decisions for specific countries (check current list on EC website)
- **SCCs** — Commission Implementing Decision (EU) 2021/914 for controller-processor and controller-controller transfers
- **UK:** UK IDTA / Addendum to EU SCCs post-Brexit

| Field | Value |
|-------|-------|
| Legal basis | Commission Implementing Decision (EU) 2021/914 |
| Article / Section | Module Two (controller-to-processor) |
| Jurisdiction | EU |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/dec_impl/2021/914/oj |

### Operational / sensor data and personal data

**Claim:** Personal data is any information relating to an identified or identifiable natural person.

| Field | Value |
|-------|-------|
| Legal basis | GDPR |
| Article / Section | Art. 4(1) |
| Jurisdiction | EU / EEA |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/reg/2016/679/oj/eng |

**Analysis framework for machine/operational data:**

| Data type | Often personal data when… |
|-----------|---------------------------|
| Operator logs with user IDs | Yes — identifies individuals |
| CCTV / badge access in warehouse | Yes — biometric or identifiable images |
| Pure machine telemetry (no person link) | Often no — but re-identification risk must be assessed |
| Aggregated/anonymised statistics | No — if truly anonymised per Art. 4(1) and Recital 26 |

| Field | Value |
|-------|-------|
| Claim | Whether operational data is personal data depends on identifiability; aggregation alone may not anonymise if re-identification is reasonably likely |
| Legal basis | GDPR |
| Article / Section | Art. 4(1); Recital 26 |
| Jurisdiction | EU / EEA |
| Confidence | Medium (fact-dependent) |
| Verify at | https://eur-lex.europa.eu/eli/reg/2016/679/oj/eng |

## Example (cited output)

**User question:** "We use AWS EU region to host customer employee data — what do we need?"

| Field | Value |
|-------|-------|
| Claim | A DPA under Art. 28(3) is required before processing; must include all mandatory clauses; sub-processor rules apply to AWS affiliates |
| Legal basis | GDPR |
| Article / Section | Art. 28(3)–(4) |
| Jurisdiction | EU |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/reg/2016/679/oj/eng |

## No-gos

- Treating all machine data as non-personal without identifiability analysis
- Omitting SCCs/transfer mechanism for non-adequate third countries
- Confusing processor with joint controller (Art. 26) without analysing purpose/means

## Further reading

- `prior-art.md` — GDPR, SCC Decision 2021/914, ICO/DPC guidance
- Escalate software-specific data handling to `software-product-legal`
