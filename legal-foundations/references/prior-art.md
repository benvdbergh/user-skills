# Prior Art — Authoritative Sources

**Related:** `../SKILL.md` · `citation-standard.md`

Web-researched official and primary sources for `legal-foundations`. Prefer EUR-Lex and government portals. Verify URLs before citing — regulations may be consolidated or amended.

## EU legislation (EUR-Lex)

| Topic | Instrument | Key articles | Verify at |
|-------|------------|--------------|-----------|
| Sale of goods (B2C) | Directive (EU) 2019/771 | Arts. 1–2 (scope), 10–11 (conformity/liability period), 13 (updates) | https://eur-lex.europa.eu/eli/dir/2019/771/oj/eng |
| Sale of goods summary | EUR-Lex summary page | Consumer remedies overview | https://eur-lex.europa.eu/EN/legal-content/summary/rules-on-contracts-for-the-sale-of-goods-between-sellers-and-consumers.html |
| Digital content & services (B2C) | Directive (EU) 2019/770 | Arts. 1, 3 (scope), 7–14 (conformity/remedies) | https://eur-lex.europa.eu/eli/dir/2019/770/oj/eng |
| GDPR | Regulation (EU) 2016/679 | Arts. 4, 12–23, 28, 32, 44–49 | https://eur-lex.europa.eu/eli/reg/2016/679/oj/eng |
| Standard Contractual Clauses | Commission Implementing Decision (EU) 2021/914 | Module Two (controller-processor) | https://eur-lex.europa.eu/eli/dec_impl/2021/914/oj |
| Rome I (choice of law) | Regulation (EC) No 593/2008 | Arts. 3–4, 9, 21 | https://eur-lex.europa.eu/eli/reg/2008/593/oj |
| Rome I summary | EUR-Lex LEGISSUM | Party choice; default rules | https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=LEGISSUM:jl0006 |
| Unfair terms (B2C) | Council Directive 93/13/EEC | Art. 3; Annex lit. (a)–(b) | https://eur-lex.europa.eu/eli/dir/1993/13/oj/eng |
| Consumer rights (B2C distance/off-premises) | Directive 2011/83/EU | Arts. 5–8 (pre-contractual info) | https://eur-lex.europa.eu/eli/dir/2011/83/oj |
| Product liability | Directive (EU) 2024/2853 | Strict liability framework | https://eur-lex.europa.eu/eli/dir/2024/2853/oj/eng |
| eIDAS (electronic transactions) | Regulation (EU) No 910/2014 | Electronic signatures/trust services | https://eur-lex.europa.eu/eli/reg/2014/910/oj |

## CJEU case law

| Case | Topic | Verify at |
|------|-------|-----------|
| C-322/14 (*El Majdoub* v *CarsOnTheWeb*) | B2B click-wrap; exclusive jurisdiction "in writing" | https://curia.europa.eu/juris/document/document.jsf?docid=165911 |
| C-49/11 (*Content Services*) | B2C distance selling; hyperlink terms (historical — CRD now applies) | https://curia.europa.eu/juris/document/document.jsf?docid=120443 |

## Official guidance (secondary — interpretation)

| Source | Topic | Verify at |
|--------|-------|-----------|
| European Commission | Consumer Rights Directive implementation guidance | https://commission.europa.eu/system/files/2019-07/crd_guidance_en_0_updated_0.pdf |
| ICO (UK) | Controller-processor contract content (UK GDPR Art. 28) | https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/accountability-and-governance/contracts-and-liabilities-between-controllers-and-processors-multi/what-needs-to-be-included-in-the-contract/ |
| Irish DPC | Practical guide to controller-processor contracts | https://www.dataprotection.ie/en/dpc-guidance/data-processing-agreements |

## Cross-border B2B liability commentary (secondary)

| Source | Topic | Note |
|--------|-------|------|
| Eversheds Sutherland | EU/UK liability limitation drafting | Secondary — use for drafting practice, not as legal basis; https://www.eversheds-sutherland.com/en/global/insights/europe-and-uk-limiting-liability-in-contracts |

## Prior art research summary (synthesize workflow)

| Source | Pattern/practice | Applicable? | Implication |
|--------|------------------|-------------|-------------|
| EUR-Lex ELI URIs | Stable canonical links for EU law | Yes | Use `eli/` URLs in all Verify at fields |
| Rome I Art. 3 | Party autonomy for B2B governing law | Yes | Core content for `contract-architecture.md` |
| GDPR Art. 28(3) | Eight mandatory DPA processor obligations | Yes | Core content for `gdpr-data-protection.md` |
| Dir. 2019/771 / 2019/770 | Complementary consumer product/digital regimes | Yes | Core content for `product-vs-service-distinction.md` |
| CJEU C-322/14 | B2B clickwrap enforceability for jurisdiction | Yes | Core content for `eula-fundamentals.md` |
| Dir. 93/13/EEC Annex | Non-excludable consumer liability for death/personal injury | Yes | Core content for `liability-structures.md` |
| National civil codes | B2B cap enforceability, privity, gross negligence | Partial | Medium confidence; flag governing law |
| Law-firm commentary (Eversheds, etc.) | Consequential loss drafting across EU | Partial | Secondary only; cite primary law where possible |

## Research gaps

- **Privity:** No EU harmonisation for B2B third-party rights — national civil codes govern
- **B2B liability caps:** No EU directive; Rome I + national law only
- **B2C clickwrap under CRD 2011/83:** C-49/11 predates CRD; current B2C click-through enforceability may differ — flag Medium confidence

## Maintenance

When citing in agent outputs:

1. Confirm EUR-Lex link resolves
2. Check for consolidated text updates (GDPR, Rome I)
3. Use WebSearch/WebFetch if user asks about recent amendments
4. Add new rows to this file when major corpora are introduced
