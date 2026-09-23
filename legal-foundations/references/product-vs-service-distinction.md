# Product vs Service Legal Distinction

**Related:** `../SKILL.md` · `contract-architecture.md` · `liability-structures.md` · `citation-standard.md`

## When to load

Determining whether a transaction is a product sale or service, Sale of Goods vs Digital Content Directive applicability, bundling effects, warranty and conformity implications.

## Core concepts

### Why classification matters

| Classification | Typical legal consequences |
|----------------|---------------------------|
| **Sale of goods** | Conformity at delivery; 2-year consumer liability period; product liability may apply |
| **Supply of digital content/services** | Ongoing conformity; update obligations; different remedy structure |
| **Service** | Performance standard; negligence-based liability; SLA metrics |

**Claim:** Directive (EU) 2019/771 governs contracts for the sale of goods (including goods with digital elements); Directive (EU) 2019/770 governs supply of digital content and digital services — the two directives complement each other.

| Field | Value |
|-------|-------|
| Legal basis | Dir. 2019/771; Dir. 2019/770 |
| Article / Section | Dir. 2019/771 Recital 21; Dir. 2019/770 scope |
| Jurisdiction | EU (B2C harmonised rules) |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/dir/2019/771/oj/eng · https://eur-lex.europa.eu/eli/dir/2019/770/oj/eng |

### Legal tests (substance over form)

Courts and regulators look at **economic reality**, not contract labels:

| Indicator | Points toward product sale | Points toward service |
|-----------|---------------------------|----------------------|
| Transfer of ownership | Yes | No |
| Defined deliverable at a point in time | Yes | No |
| Ongoing performance obligation | No | Yes |
| Availability/uptime commitments | Unusual | Common (SLA) |
| Customer receives a tangible or downloadable good | Yes | No |

**Claim:** B2B classification for warranty and liability is primarily governed by national contract law and agreed terms; EU consumer directives apply to B2C transactions.

| Field | Value |
|-------|-------|
| Legal basis | Dir. 2019/771; Dir. 2019/770; national B2B contract law |
| Article / Section | Directive scope articles (consumer contracts) |
| Jurisdiction | EU |
| Confidence | Medium (B2B fact-dependent) |
| Verify at | https://eur-lex.europa.eu/eli/dir/2019/771/oj/eng |

### Directive (EU) 2019/771 — Sale of Goods

**Claim:** Applies to sales contracts between traders and consumers for goods, including goods with digital elements where digital content is incorporated or interconnected and necessary for the goods to perform their functions.

| Field | Value |
|-------|-------|
| Legal basis | Directive (EU) 2019/771 |
| Article / Section | Art. 1(1); Art. 2(5)–(7) (definitions) |
| Jurisdiction | EU (B2C) |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/dir/2019/771/oj/eng |

**Claim:** Seller is liable for lack of conformity existing at delivery; for goods with digital elements, seller must provide updates to maintain conformity for the period the consumer may reasonably expect.

| Field | Value |
|-------|-------|
| Legal basis | Directive (EU) 2019/771 |
| Article / Section | Art. 10 (conformity); Art. 13 (updates for goods with digital elements) |
| Jurisdiction | EU (B2C) |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/dir/2019/771/oj/eng |

**Claim:** Rebuttable presumption that lack of conformity within two years of delivery existed at delivery (unless incompatible with nature of goods).

| Field | Value |
|-------|-------|
| Legal basis | Directive (EU) 2019/771 |
| Article / Section | Art. 11(2) |
| Jurisdiction | EU (B2C) |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/dir/2019/771/oj/eng |

### Directive (EU) 2019/770 — Digital Content & Services

**Claim:** Applies to contracts where the trader supplies digital content or digital services to the consumer, including where the consumer provides personal data as counter-performance.

| Field | Value |
|-------|-------|
| Legal basis | Directive (EU) 2019/770 |
| Article / Section | Art. 1(1); Art. 3 |
| Jurisdiction | EU (B2C) |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/dir/2019/770/oj/eng |

**Claim:** Digital content must conform to the contract; trader must ensure conformity for the duration of the contract or the period the consumer may reasonably expect for one-off supplies.

| Field | Value |
|-------|-------|
| Legal basis | Directive (EU) 2019/770 |
| Article / Section | Arts. 7–8 |
| Jurisdiction | EU (B2C) |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/dir/2019/770/oj/eng |

**Claim:** Standalone digital content on a tangible medium (e.g. DVD as carrier only) falls under Dir. 2019/770, not Dir. 2019/771.

| Field | Value |
|-------|-------|
| Legal basis | Dir. 2019/771 Recital 21; Dir. 2019/770 scope |
| Article / Section | Recital 21 (2019/771) |
| Jurisdiction | EU |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/dir/2019/771/oj/eng |

### Bundling — when adding services changes classification

| Bundle type | Typical treatment |
|-------------|-------------------|
| Product + installation (one price) | Often single sales contract; installation may be ancillary obligation |
| Product + multi-year maintenance | Hybrid — sale + service agreement; split terms advisable |
| SaaS + optional hardware | Primarily digital service; hardware may be separate sale or lease |
| Integrated system (single deliverable) | Complex — escalate to `integrated-systems-legal` |

**Claim:** Bundling does not automatically convert a product sale into a service; courts analyse whether distinct obligations exist and whether the digital element is ancillary or primary.

| Field | Value |
|-------|-------|
| Legal basis | Dir. 2019/771; Dir. 2019/770; national contract law |
| Article / Section | Recital 21 (2019/771) — goods with digital elements |
| Jurisdiction | EU |
| Confidence | Medium |
| Verify at | https://eur-lex.europa.eu/eli/dir/2019/771/oj/eng |

### Warranty duration and remedies (B2C summary)

| Regime | Minimum conformity period | Key remedies |
|--------|---------------------------|--------------|
| Sale of goods (2019/771) | 2-year presumption (Art. 11) | Repair, replacement, price reduction, contract termination |
| Digital content (2019/770) | Duration of contract or reasonable expectation | Bring into conformity, proportionate price reduction, termination |

## Example (cited output)

**User question:** "We sell smart conveyor controllers with cloud analytics — which directive applies?"

| Field | Value |
|-------|-------|
| Claim | Physical controllers with incorporated/interconnected digital content necessary for function → Dir. 2019/771 (goods with digital elements); standalone cloud analytics subscription → Dir. 2019/770 |
| Legal basis | Dir. 2019/771; Dir. 2019/770 |
| Article / Section | Dir. 2019/771 Art. 2(6); Recital 21 |
| Jurisdiction | EU (B2C) |
| Confidence | Medium (depends on contract structure) |
| Verify at | https://eur-lex.europa.eu/eli/dir/2019/771/oj/eng |

## No-gos

- Applying consumer directive remedies to clearly negotiated B2B contracts without analysis
- Treating all software as digital content regardless of goods-with-digital-elements test
- Ignoring update obligations for smart products under Dir. 2019/771

## Further reading

- `prior-art.md` — Dir. 2019/771, Dir. 2019/770 EUR-Lex summaries
- `liability-structures.md` — product strict liability vs service negligence
- Escalate integrated bundles to `integrated-systems-legal`
