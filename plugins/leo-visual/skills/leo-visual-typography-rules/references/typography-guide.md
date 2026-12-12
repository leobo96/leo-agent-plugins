
# Typography

Browsers set text badly by default in predictable ways: lines run too long, digits jitter as they tick, underlines slice through descenders, a fake bold sneaks in when a weight file is missing. The remedies are small and mechanical. Context decides which rule applies: a data cell, a hero headline, a form hint and an essay paragraph each deserve their own treatment, so never flatten them into a single recipe.

**Stay inside the project's styling idiom.** Before proposing any change, identify how the codebase expresses styles — Tailwind utilities, vanilla CSS, CSS Modules, styled-components, StyleX — and phrase every fix in that same idiom. [tailwind-map.md](tailwind-map.md) translates each declaration in this skill into its Tailwind utility for exactly this purpose. A typography fix is never a justification for bolting a second styling approach onto a codebase.

## Reference files

Open the file that matches the problem at hand:

- [typefaces-and-formats.md](typefaces-and-formats.md) — picking and pairing families, file formats, why equal font sizes look unequal
- [font-capabilities.md](font-capabilities.md) — variable axes, OpenType features, stylistic sets, small caps, numerals
- [scale-and-rhythm.md](scale-and-rhythm.md) — building a size scale, leading, tracking, cropping built-in space with `text-box`
- [line-behavior.md](line-behavior.md) — measure, wrap modes, truncation, character choice, language and direction
- [polish-and-accessibility.md](polish-and-accessibility.md) — underlines, selection, carets, decorative treatments, size and contrast floors
- [tailwind-map.md](tailwind-map.md) — every property above, translated to Tailwind

## Rules in one place

The reasoning behind each rule lives in the topical files above; this file holds the audit path.

- **Use the high-level property, not the raw tag:** `font-weight: 620` not `"wght" 620`, `font-optical-sizing: auto`, `font-variant-numeric: tabular-nums` not `"tnum" 1`. High-level properties still behave when a fallback font renders; raw tags silently stop working. Raw tags are for custom axes and numbered sets only.
- **Ship `woff2` only**; loading strategy (preload, `font-display`, subsetting) is the project's decision, not this skill's. Declare `font-synthesis: none` so a missing weight file shows as a regression, not a faked bold.
- **Two typefaces cover most products, three is the ceiling;** pair for contrast, not resemblance. Every size comes from a scale; on a team name the steps by role (`text-caption`, `text-body-lg`).
- **Casing is presentation:** keep strings in sentence case and use `text-transform`.
- **Smooth once at the root** (`antialiased`), **write direction-neutral CSS** (logical properties, `lang`, `dir="rtl"`), tune underlines from the font's metrics, keep `::selection` legible and `user-select: none` on control labels only.

## Auditing existing code

When asked to review or fix typography in a codebase:

1. Detect the styling system first and phrase every fix in it.
2. Sweep the checklist below against the real text roles on screen — body, headings, labels, live numbers, inputs — not just the stylesheet.
3. Report findings grouped by file. Each finding is one bullet: where it is, what's wrong, the corrected declaration in the project's idiom, and which rule it serves.
4. Stay silent on rules the code already follows; a short list of true issues beats an exhaustive tour.
5. Fix with the smallest possible diff. Typography work should not restructure markup unless an animated underline or an expandable truncation genuinely requires an extra element.

## Fast diagnoses

| Symptom | Likely cause | Fix |
| --- | --- | --- |
| Layout twitches as a number ticks | Proportional figures | `font-variant-numeric: tabular-nums` |
| Bold looks smudged or too black | Weight file never loaded, browser faked it | Load the weight; set `font-synthesis: none` |
| Tapping a field on iPhone zooms the page | Input text under `16px` | `16px` on small viewports (`text-base md:text-sm`) |
| Headline breaks seven words / one word | Default greedy wrapping | `text-wrap: balance` |
| Paragraph ends on a stranded single word | No orphan control | `text-wrap: pretty` |
| Underline slices through g, y, p | Skip-ink or position off | `text-decoration-skip-ink: auto`, `from-font` metrics |
| Long URL blows out a card | No break opportunity | `overflow-wrap: break-word` |
| Weight change does nothing on some machines | Weight set via `"wght"` raw tag | `font-weight` |
| Text feels cramped in one component, airy in another | One-off sizes and line-heights | Route everything through the scale |
| Reading a paragraph feels like work | Measure far beyond 75 characters | Cap the column near `65ch` |
| ALL-CAPS strings scattered through JSX | Casing baked into copy | Sentence case + `text-transform: uppercase` |
| Ellipsis with no way to see the rest | Truncation without an escape hatch | Tooltip, title attribute, or expand control |
| Layout mirrored wrong in Arabic/Hebrew | Physical margin/padding/text-align | Logical properties, `text-align: start` |
| Faint gray text failing audits | Contrast under `4.5:1` | Darken until AA passes (`3:1` allowed ≥ ~`24px`) |

## Checklist

- [ ] Font binaries are `woff2`
- [ ] `font-synthesis: none` present; nothing renders a fabricated bold or italic
- [ ] Weights and features go through `font-weight` / `font-variant-*`; raw tags reserved for custom axes and numbered sets
- [ ] Every `font-size` traces back to the scale
- [ ] Line-height unitless: near `1.1` for display, `1.5`–`1.6` for body
- [ ] Tracking: slightly negative on display sizes, slightly positive on small uppercase, absent on body
- [ ] Reading columns capped near `65ch` (45–75 characters)
- [ ] `text-wrap: balance` on headings, `pretty` on short descriptive blocks
- [ ] Live or changing numbers use `tabular-nums`
- [ ] Every truncation offers a route to the full string
- [ ] Source strings keep human casing; any shouting is done by CSS
- [ ] Underlines tuned — `from-font` or explicit thickness, offset and skip-ink
- [ ] Mobile inputs at `16px` or larger; no `maximum-scale=1`
- [ ] Sizes at or above the floors; contrast meets `4.5:1` / `3:1`
- [ ] Smoothing declared once at the root
- [ ] Logical properties plus `lang`/`dir` wherever direction can vary
- [ ] Any `::selection` override stays readable
