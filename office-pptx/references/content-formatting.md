# Placeholder content formatting

Related: SKILL.md (skill root), `mcp-tools.md`, `skill-escalation.md`.

**When to load:** writing `populate_placeholder` content, speaker-note text is plain, or choosing `content_type`.

**Source:** `powerpoint_mcp/tools/populate_placeholder.py` (`process_simple_html`, `detect_content_type`, `render_matplotlib_plot`) and the `populate_placeholder` / `add_animation` wrappers in `powerpoint_mcp/server.py`.

## Core practices

- Read the shape name from `slide_snapshot` first.
- `content_type=text` for copy, including HTML. `image` for a picture path. `plot` for matplotlib. `auto` only detects an image by file extension; any other string is text.
- HTML is a small tag set, not full HTML. Unsupported tags are stripped.
- Speaker notes (`add_speaker_notes`) are plain `notes_text`. Do not rely on these tags there.

## Tags

| Tag | Result |
|-----|--------|
| `b`, `i`, `u` | Bold, italic, underline |
| `red`, `blue`, `green`, `orange`, `purple`, `yellow`, `black`, `white` | Font color. Element names, not a color attribute. `yellow` is accepted |
| `ul` / `li` | Bullet lines (`•`), separated by line breaks |
| `ol` / `li` | Numbered lines (`1.`, `2.`, …), separated by line breaks |
| `br` | Line break |
| `latex` | PowerPoint equation via LaTeX-to-math |
| `para` | Paragraph break. This is what `add_animation` `animate_text=by_paragraph` steps through |

Lists use line breaks, not paragraph breaks, so a whole list animates as one unit. Wrap each revealed group in `para` when bullets must appear separately.

Color tags in source: red, blue, green, orange, purple, yellow, black, white.

## Examples

Title with emphasis:

```text
Quarterly results: <b>revenue</b> and <red>margin</red>
```

Bullets (one animation unit):

```text
<ul><li>First point</li><li>Second point</li></ul>
```

Two groups that can fade in separately:

```text
<para><ul><li>Point A</li><li>Point B</li></ul></para><para><ul><li>Point C</li></ul></para>
```

Then `add_animation` with `animate_text=by_paragraph`.

Inline equation:

```text
Quadratic: <latex>x=\frac{-b\pm\sqrt{b^2-4ac}}{2a}</latex>
```

Image (extension makes `auto` choose image):

```text
content: charts/chart.png
content_type: image
```

Matplotlib (`content_type` must be `plot`):

```text
plt.plot([1, 2, 3], [1, 4, 9])
plt.title("Squares")
plt.grid(True)
```

## Frameworks

| Behavior | Verified in source |
|----------|-------------------|
| Tag set and `para` vs list breaks | `process_simple_html` |
| `auto` is extension-only | `detect_content_type` |
| Plot namespace is `plt`, `matplotlib`, `np`, `numpy` | `render_matplotlib_plot` |
| `plt.savefig(...)` and `plt.close(...)` are stripped, then the tool saves the figure | `render_matplotlib_plot` |

## No-gos

- Full HTML, CSS, or scripts inside `content`.
- A `color` attribute. Use `red`, `blue`, and the other element names.
- `content_type=auto` for plot code (it will be inserted as text).
- `plt.savefig` or `plt.close` in plot code (stripped; the tool saves the figure).
- COM `TextRange.Text = ...` inside `evaluate` for formatted copy. Use `skills.populate_placeholder`.

## Further reading

- `mcp-tools.md` for `populate_placeholder` and `add_animation` parameters.
- `https://github.com/Ayushmaniar/powerpoint-mcp/blob/main/powerpoint_mcp/tools/populate_placeholder.py`
