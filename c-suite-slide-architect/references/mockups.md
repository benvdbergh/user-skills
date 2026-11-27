# Mockups with an image tool

**Related:** [../SKILL.md](../SKILL.md) · [visual-frameworks.md](visual-frameworks.md) · [review-rubric.md](review-rubric.md)

Load at G2 and G3. A mockup is a low-fidelity layout sketch. It helps the user decide on the layout before you write the full blueprint. It is not a deliverable.

## When to generate

1. Generate only after the user accepts the G2 offer in this run.
2. One "yes" covers one mockup per G3 option (three or fewer) and two revision rounds.
3. Ask again before you generate more images.
4. If no image tool is available, skip mockups. Tell the user in one line.

## Privacy

Image prompts and reference images go to an external image model.

1. Use generic labels and placeholder figures (`00%`, `EUR 0.0 M`) by default.
2. Do not put customer names, people names, or real financial figures in a prompt unless the user allows it.
3. In Review mode, say in the G2 question that the slide screenshot goes to the image model.

## Prompt pattern

Call the image tool (in Cursor: `GenerateImage`) with `aspect_ratio` `16:9`. Name the file `<slide-name>-mockup-<option>-v<n>.png`.

Fill this description from the blueprint zone map:

```text
Low-fidelity wireframe mockup of a 16:9 executive presentation slide. Flat vector
style, white background, grayscale with one accent color (<accent>). Thin hairline
grid lines. Top band: a two-line headline placeholder on the left; a small
<tracker form> at the top right with part <n> filled in the accent color.
Second row: <k> KPI tiles with large placeholder numbers such as "00%".
Body: <framework snippet>. Right column: a high-contrast decision box filled with
the accent color. Bottom: a thin footer line with small source text.
Short labels only, one to three words each: <labels>.
No data charts, no photos, no logos, no 3D, no gradients.
```

Remove the parts of the pattern that the blueprint does not have, for example the KPI strip.

## Framework snippets

| Framework | Body snippet |
|-----------|--------------|
| Bento grid | "a grid of `<n>` rectangular cards of different sizes; the largest card at the top left labeled '`<label>`'; each card has a small colored status dot with a letter" |
| Merged matrix | "a table with `<c>` columns and `<r>` rows; one wide bar spans all columns in row `<i>`, labeled '`<shared element>`', tinted light gray" |
| Value chain with swimlanes | "a row of `<n>` interlocking chevron arrows across the top of the body; below, `<l>` horizontal swimlanes with small status dots; a diamond marker between chevrons `<a>` and `<b>`" |
| Foundation stack | "`<n>` stacked horizontal layers from bottom to top labeled `<labels>`; a bracket on the right side spans the bottom two layers" |
| Flywheel | "a circular loop of `<n>` stages with clockwise arrows around a central circle labeled '`<core>`'; a small warning triangle on the arc between stages `<a>` and `<b>`" |

## Options mockups (G3)

1. Generate one image for each option.
2. Use the same style, accent, and labels in each image. The user then compares layouts, not styles.
3. Name the files with the option letter: `-mockup-a-v1.png`, `-mockup-b-v1.png`.

## "After" mockup (Review mode)

1. Pass the original slide screenshot in `reference_image_paths`.
2. Start the description with: "Redesign of the attached slide as a low-fidelity wireframe. Keep the background color, the logo position, and the brand accent color of the attached slide."
3. Add: "Ignore the green boxes and the yellow ID labels in the attached image." The `slide_snapshot` screenshot shows these marks.
4. Then describe the new layout with the prompt pattern.

## After generation

1. Do not repeat the image as Markdown when the tool shows it in chat (Cursor shows it).
2. Ask: "Keep this layout, change it, or see another option?"
3. Apply the feedback in the next revision. After two revisions, ask before you generate more.

## Limits

- Text in generated images is often wrong. Keep labels to one to three words. The final copy lives in the blueprint.
- Do not ask the image model for data charts. Use simple bar or line shapes as placeholders.
- Do not paste the mockup into the deck. The build skill builds the real slide.
