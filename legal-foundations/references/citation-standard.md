# Evidence & Citation Standard

**Related:** `../SKILL.md` · All topic references apply this format · Architecture spec §A.6

## When to load

Always — before making any statement of legal consequence in any legal advisory skill output.

## Citation format

Every legally consequential statement must include:

| Field | Content |
|-------|---------|
| **Claim** | The legal conclusion or statement, in plain language |
| **Legal basis** | The specific directive, regulation, standard, or statute |
| **Article / Section** | The specific article, recital, or section number |
| **Jurisdiction** | EU, UK, UAE, global, etc. |
| **Confidence** | High / Medium / Low |
| **Verify at** | Official source URL (EUR-Lex, legislation.gov.uk, government portal) |

### Confidence levels

| Level | When to use |
|-------|-------------|
| **High** | Direct, unambiguous application of a clear legal rule to stated facts |
| **Medium** | Application requires interpretation, analogy, or incomplete facts; counsel recommended before acting |
| **Low** | Emerging area, conflicting sources, or significant fact-dependency; counsel required |

## Rules

1. **No citation → no claim** — if a citation cannot be provided, flag the statement as **unverified**.
2. **Prefer primary sources** — EUR-Lex for EU law; official government portals for national law.
3. **Distinguish law from practice** — law review articles and law-firm commentary are secondary; use for interpretation only, not as legal basis.
4. **State jurisdiction explicitly** — EU rules do not automatically apply outside the EEA without a connecting factor.
5. **Do not present as legal advice** — outputs are legal information for review by qualified counsel.

## Example (model output)

**Claim:** A processor must process personal data only on documented instructions from the controller.

| Field | Value |
|-------|-------|
| Legal basis | Regulation (EU) 2016/679 (GDPR) |
| Article / Section | Art. 28(3)(a) |
| Jurisdiction | EU / EEA |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/reg/2016/679/oj/eng |

**Claim:** B2B parties may choose the law governing their contract.

| Field | Value |
|-------|-------|
| Legal basis | Regulation (EC) No 593/2008 (Rome I) |
| Article / Section | Art. 3(1) |
| Jurisdiction | EU (cross-border contracts) |
| Confidence | High |
| Verify at | https://eur-lex.europa.eu/eli/reg/2008/593/oj |

## No-gos

- Stating legal conclusions without the citation table or equivalent inline fields
- Citing blog posts or commercial templates as primary legal authority
- Omitting confidence level on interpretive questions
- Presenting skill output as a substitute for qualified legal advice

## Further reading

- `prior-art.md` — consolidated EUR-Lex and official source index
- Architecture spec §A.6 (Ai-Vault `_cai/legal-skill-architecture-spec.md`)
