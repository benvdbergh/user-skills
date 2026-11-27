---
skill: c-suite-slide-architect
type: skill-escalation
---

# Skill Escalation — c-suite-slide-architect

**Related:** [../SKILL.md](../SKILL.md)

## Owns

- The executive narrative of a slide or deck: action titles, SCR arc, pyramid, storyline check.
- The framework and grid choice, the zone map, the zone copy, and the visual encoding.
- Cross-slide continuity and the continuity ledger.
- The review of executive slides against the rubric, and the revised blueprint.
- Low-fidelity layout mockups made with an image tool.

## Does Not Own

- Creating, editing, or saving `.pptx` files → `office-pptx`
- KION templates, layouts, colors, and fonts → `kion-pptx` (Ai-Vault project skill)
- Other brand identity rules → `brand`
- HTML slide decks → `slides`
- Charts from real data → `office-pptx` (plot placeholder) or `office-xlsx`
- Editable diagram files (draw.io, Mermaid) → `diagram`
- Research to find the numbers → `research-analysis` or `deep-research`
- Value proposition content → `value-propositions`
- Roadmap content and sequencing → `product-roadmap`
- Design tokens and CSS variables → `design-system`
- Banners and marketing images → `banner-design`

## Escalation Paths

| Request | Escalate to |
|---------|-------------|
| "Build this in PowerPoint", "apply the changes to the deck" | `office-pptx` |
| "Use the KION template", "make it on-brand for KION" | `kion-pptx` with `office-pptx` |
| "Make it an HTML presentation" | `slides` |
| "Chart this data on the slide" | `office-pptx` or `office-xlsx` |
| "Draw this as a draw.io diagram" | `diagram` |
| "Find the market numbers for this slide" | `research-analysis` |
| "Write the value proposition" | `value-propositions` |

## Composition Rules

1. Run this skill first to fix the narrative, the framework, and the zone map. Then hand the blueprint to the build skill.
2. The build skill owns all file writes and their safety policy. This skill does not write `.pptx` or HTML files.
3. When a brand skill applies, its colors, fonts, and layouts override the defaults of this skill. Map the zones to the brand layout.
4. When a research skill supplies numbers, replace the placeholders and remove them from *Open data requests*.
