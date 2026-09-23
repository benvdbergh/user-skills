---
name: interior-design-from-photos
description: >-
  Redesigns interior spaces from one or more reference photos using professional
  site-analysis practices, structured design briefs, and platform-aware AI prompt
  templates. Use when the user uploads room photos, asks to redesign or restyle a
  space, virtual staging, room makeover from photo, interior AI prompts, or
  photo-based decor refresh. Does not own construction documents, structural
  engineering, procurement, or full brand/CIP work.
license: MIT
metadata:
  author: benvd
  version: "1.0.0"
---

# Interior Design from Photos

Photo-driven interior redesign: **intake → analyze → brief → prompt → generate → verify**. Treat AI output as **concept visualization** unless geometry-aware tools or measured plans exist.

## Scope

| Owns | Does not own |
|------|----------------|
| Photo intake guidance, room analysis from images | Measured as-built drawings, permit/code compliance |
| Design briefs, mood direction, layout recommendations | Structural/MEP changes without professional review |
| AI prompt templates (preserve vs change language) | Furniture SKU sourcing, contractor bids |
| Multi-photo consistency constraints | Real-estate MLS compliance in user's jurisdiction (flag only) |
| QA checklist for AI spatial hallucinations | 3D photogrammetry execution (recommend tools/process) |

**Escalate:** full brand palette/voice → `brand`; design tokens/UI mockups → `design-system` or `ui-styling`; UX for spatial apps → `ux-designer`; deep market research → `deep-research`.

## When to Use

- User attaches **one or more room photos** and wants a redesign, restyle, or staging concept
- Requests for **interior AI prompts**, virtual staging, or "make this room look like X"
- Room makeover planning where photos are the primary input
- Comparing **2–3 style directions** from the same photo set

**Do not use for:** empty greenfield floor plans without photos (use standard interior planning); exterior-only landscaping; commercial FF&E specification at build-ready detail.

## Workflow

Copy and track progress:

```
- [ ] 1. Photo intake & quality check
- [ ] 2. Extract constraints from image(s)
- [ ] 3. Clarify gaps with user (dimensions, keep/remove, budget tier)
- [ ] 4. Write design brief + constraint block
- [ ] 5. Select workflow pattern (full room / masked / concept)
- [ ] 6. Generate prompts (primary + negatives)
- [ ] 7. Produce outputs (text plan and/or image generation)
- [ ] 8. QA against originals; iterate or disclose limitations
```

### Step 1 — Photo intake

**Minimum (one photo, concept tier):**
- Corner or doorway shot, **chest height (~4–5 ft)**, camera **level**
- **Landscape** orientation; **all lights on** + daylight; no flash
- Show **≥2 walls**; declutter when possible
- Note lens type (phone 0.5x wide-angle distorts scale)

**Better (multi-photo, higher fidelity):**
- 2–3 angles per room: primary corner + wider doorway fallback
- Consistent white balance (~5200–5500K) across set
- Detail shots of materials, problem areas, built-ins
- Optional: floor plan or one known dimension (door ~80 in, ceiling height)

**Reject or warn** when photos are dark, blurry, extreme fisheye, heavily cluttered, or single flat-on-wall with no depth cues.

### Step 2 — Extract from photos (before prompting)

Build a structured inventory:

| Category | Record |
|----------|--------|
| Architecture | Walls, windows, doors, ceiling cues, built-ins, openings |
| Fixed elements | Flooring, fireplace, radiators, visible outlets |
| Furniture | Keep / replace / remove per piece |
| Circulation | Entry paths, apparent bottlenecks (30–36 in target paths) |
| Focal point | Fireplace, window, media wall, etc. |
| Light | Window wall, time of day, mixed artificial light |
| Style signals | Existing palette, era, materials |
| Ambiguity flags | Mirrors, occlusion, missing corners → ask user |

**From photos alone you can infer:** style direction, clutter level, rough layout, visible focal points, keep-vs-replace candidates.

**Cannot infer reliably:** exact dimensions, door swings, MEP locations, structural constraints, true color under mixed light. **Ask the user** before specifying purchases or structural changes.

### Step 3 — Clarify with user

Confirm when missing:

- Room purpose and who uses it
- **Immovables** (windows, doors, built-ins, flooring if staying)
- Budget tier: refresh (~cosmetic) / mid (anchors + textiles) / premium (custom)
- Style references (names, links, or mood images)
- Output intent: **personal concept** vs **client/listing** (triggers disclosure rules)
- Dimensions or floor plan if layout-sensitive

### Step 4 — Design brief

Use this template:

```markdown
## Room redesign brief

**Room:** [type + name]
**Purpose:** [primary use]
**Output tier:** concept | client presentation | listing (disclosed)

### Immovable (do not change in AI)
- [windows, doors, layout, built-ins, flooring if fixed]

### Change scope
- [walls / furniture / textiles / lighting mood / declutter]

### Style direction
- [2–3 style anchors + palette + materials]

### Functional rules
- Traffic paths: maintain [entries]; focal point: [element]
- Color approach: 60% / 30% / 10% [dominant / secondary / accent]

### Known dimensions
- [user-supplied only; tag source]

### Disclosure (if listing/client)
- [virtually staged / concept only / not as-built]
```

Apply professional sequencing: **circulation and focal point first**, then anchor furniture, then textiles and accents. Layer lighting: ambient + task + accent.

### Step 5 — Select workflow pattern

| Pattern | When | Preservation |
|---------|------|----------------|
| **A — Full-room restyle** | New mood, same rough layout | img2img + structure conditioning; lower denoise |
| **B — Regional edit** | Paint, one sofa, declutter zone | Mask/inpaint; change list only |
| **C — Concept exploration** | Early direction, layout flexible | Text + style refs; accept layout drift |
| **D — Multi-angle set** | Same room, several photos | Shared constraint block; per-angle prompts |

**Tool routing (default → fallback):**
1. **Cursor `GenerateImage`** with reference images when user wants visuals in-chat
2. **Instruction-following edit models** — delta prompts ("Change X. Keep layout exactly the same.")
3. **Midjourney V7+** — mood boards; `--sref` style, `--oref` object lock; not build documents
4. **SD/Flux + Depth ControlNet** — highest layout fidelity when user runs local/ComfyUI

### Step 6 — Prompt engineering

**Core formula** (photo attached):

```
[Room type] + [Style anchor] + [2–3 materials/colors] + [Lighting/mood] + [Preserve clause] + [Camera/quality]
```

**Delta pattern** (preferred when photo is the base):

```
Apply [style] to this room. Change: [specific surfaces/furniture/textiles].
Keep unchanged: [window positions, room layout, ceiling height, camera angle, built-ins].
Lighting: [direction + quality]. Mood: [1–2 words].
Photorealistic interior photography, straight verticals, grounded furniture with contact shadows.
```

**Task-specific templates:**

**T1 — Decor-only restyle (layout locked)**
```
[Room type], [style] aesthetic. Change: wall color to [X], textiles to [materials], replace accent chairs with [description].
Keep: furniture layout, window wall, flooring, camera angle. Soft [direction] daylight. Uncluttered, rental-friendly.
```

**T2 — Material / color swap**
```
Replace [element] with [material/color]. Keep all other furniture and layout exactly the same.
Maintain existing light direction from [left/right] window.
```

**T3 — Furniture swap (single piece)**
```
Same room and camera angle. Replace [old piece] with [new piece: style, material, color].
Grounded on floor, realistic contact shadows. Do not move windows or doors.
```

**T4 — Virtual staging (empty → furnished)**
```
Virtual staging: empty [room type] → [style]. Keep: all architectural elements, floor material, window count and positions.
Add: [anchor pieces + rug + plants]. Bright natural daylight, MLS-style interior photography, straight verticals.
```

**T5 — Style from moodboard (multi-reference)**
```
[Room description from photo]. Apply palette and materials from reference moodboard.
Preserve room geometry and camera perspective. Photorealistic, architectural photography, 24mm interior lens.
```

**T6 — Multi-photo consistency block** (prepend to each angle's prompt)
```
CONSTRAINT SHEET (all views): [N] windows on [wall]; door on [wall]; ceiling [height if known]; palette [tokens]; do not add/remove openings.
This is view [1/2/3] — maintain consistency with other angles of the same room.
```

**Midjourney parameters** (when applicable, V7):
- Style transfer: `--sref [url] --sw 100–200 --style raw`
- Object lock: `--oref [url] --ow 80–200`
- Geometry: `--no fisheye, warped lines, floating furniture, bent walls`
- Aspect: `--ar 3:2` or `4:3` for interiors

**Stable Diffusion / Flux** (when applicable):
- Depth ControlNet scale ~0.7–0.8 from source photo
- img2img denoise **0.35–0.55** (preserve layout); **0.6+** (more change)
- Weight materials: `(limewash plaster walls:1.2)`

**Negative prompt baseline** (SD/ComfyUI; MJ uses `--no`):

```
blurry, low quality, cartoon, illustration, watermark, text, logo,
floating furniture, impossible geometry, fisheye, warped walls, bent verticals,
oversaturated HDR, lens flare, clutter, messy cables, people, pets,
extra windows, duplicate doors, melted furniture legs
```

**Prompt discipline:**
- Put **materials and constraints first**; lighting/camera last
- Keep under ~200 words; one primary change per iteration
- Prefer **stacked refinement** over restarting (add lighting, then textiles, then decor)
- Never rely on "keep layout" text alone — pair with photo reference + low denoise/mask

### Step 7 — Generate outputs

Deliver as appropriate:

1. **Written redesign plan** — layout notes, palette (60-30-10), furniture suggestions, lighting layers, shopping priorities (anchors first)
2. **2–3 style variations** — same constraints, different style anchors
3. **Image concepts** — via `GenerateImage` with user's photos as references when requested

When generating images, attach reference photo(s) and include the **constraint block** in the prompt.

### Step 8 — QA checklist

Compare every output to source photo(s):

- [ ] Window/door **count and wall** unchanged (unless user approved)
- [ ] Ceiling height and room proportions plausible (wide-angle inflation flagged)
- [ ] Furniture **grounded**; shadows match light direction
- [ ] No invented architecture (extra openings, fireplaces)
- [ ] Style matches brief; no accidental style mixing
- [ ] Traffic paths not blocked
- [ ] For listings: disclosure text prepared; originals retained

**If QA fails:** narrow scope (masked edit), lower change strength, or regenerate with stronger preserve language. Max 2 refinement cycles before reporting limitation.

## Multi-photo playbook

| Goal | Practice |
|------|----------|
| AI mood exploration | One hero angle + shared CONSTRAINT SHEET; verify openings on every output |
| Same room, multiple views | Identical palette/material tokens; note each camera angle separately |
| Cross-room cohesion | Match white balance and lighting intent; repeat 2–3 material tokens |
| Survey-grade consistency | Recommend photogrammetry or floor-plan-first tools (Planner 5D, measured survey) — outside this skill's execution |

## Ethics & disclosure

For client-facing or **real-estate** outputs:

- Label **virtually staged / concept / not as-built**
- Do not use AI to hide defects (water damage, cracks, wrong flooring)
- Jurisdiction rules vary (e.g. California AB 723 requires disclosure of material digital alterations); **user must confirm local rules**
- Keep unaltered originals alongside staged versions

## Composability

| Need | Skill |
|------|-------|
| Brand colors, voice | `brand` |
| HTML visualization / mockups | `ui-styling`, `web-visual` |
| Design tokens | `design-system` |
| Slides for client presentation | `slides` |
| Canvas comparison board | `canvas` |

## Examples

**Example 1 — Single photo, Scandinavian refresh**

Input: Corner living-room photo, user wants lighter and calmer.

Actions: Run intake → brief → T1 prompt → written plan + optional GenerateImage.

Output brief excerpt: Keep layout and bay window; swap to white oak media unit, linen sofa, wool rug; 60% warm white walls, 30% natural wood, 10% sage accents; north-light mood.

**Example 2 — Two photos, same bedroom**

Input: Corner + detail of closet wall.

Actions: Build constraint sheet from both → T6 on each angle → QA window count matches.

**Example 3 — Listing staging**

Input: Empty room, agent client.

Actions: T4 virtual staging → QA → deliver with disclosure boilerplate: "Virtually staged for illustration; actual room is unfurnished."

## Prior art

Research synthesized from professional interior workflow sources (site survey, space planning, color 60-30-10), AI interior tooling patterns (img2img, ControlNet depth, masked edit), and prompt-engineering guides (ROOM3D, ArchGee, Midjourney V7 reference docs, ReRoom/ComfyUI workflows). Key references:

- https://punchlist.com/article/interior-design-process-guide/
- https://spacesbykelly.com/site-survey-essentials/
- https://room3d.net/en/blog/ai-interior-design-prompts-guide-2026
- https://blog.reroom.ai/beginners-guide-to-ai-powered-interior-design-workflow-part-3
- https://archgee.com/blog/ai-rendering-prompt-engineering
- https://blog.chaos.com/ai-tools-for-interior-design
- https://naeba.org/naeba-issues-guidance-on-virtual-staging-and-digital-photo-alterations-in-real-estate/
