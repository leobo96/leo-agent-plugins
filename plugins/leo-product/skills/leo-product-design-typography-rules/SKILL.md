---
name: leo-product-design-typography-rules
description: Use when choosing or fixing text on the web - typefaces and font files, variable-font axes, type scale, leading and tracking, line length, wrapping and truncation, underlines, selection, form text, WCAG floors, or a CSS-to-Tailwind lookup.
---

# Typography

Prescriptive rules for text on the web. This skill is a router: load the full guide for the rule set and checklist, or one focused reference for the topic at hand. Color is `leo-product-design-color-rules`; layout and hierarchy are `leo-product-design-visual-foundations-rules`.

## Core rules
- **Files first.** Self-host WOFF2, preload the one or two faces above the fold, set `font-display` deliberately, and match fallback metrics so swapping does not shift layout.
- **Scale is a system.** A small set of sizes on a ratio, one body size, line-height set per size, never per element.
- **Lines are measured.** Body line length 45 to 75 characters; looser leading for long lines, tighter for large headings; tracking tightens as size grows.
- **Wrap on purpose.** `text-wrap: balance` for headings, `pretty` for paragraphs, explicit truncation with a tooltip or expansion path.
- **Real characters.** Curly quotes, proper dashes, ellipsis, non-breaking space where a break reads wrong.
- **Floors.** Body text 16px minimum on mobile inputs, contrast per WCAG, respect user zoom and font-size settings.

## Which reference
| Task | Load |
|---|---|
| Audit existing text code, fast diagnoses, the full checklist | `references/typography-guide.md` |
| Picking, pairing, formats and licensing of typefaces | `references/typefaces-and-formats.md` |
| Variable-font axes, OpenType features, what a font can do | `references/font-capabilities.md` |
| Type scale, vertical rhythm, sizes and weights | `references/scale-and-rhythm.md` |
| Leading, tracking, line length, wrapping, truncation, hyphenation | `references/line-behavior.md` |
| Underlines, selection, form text, accessibility floors | `references/polish-and-accessibility.md` |
| Translating a typographic decision into Tailwind classes | `references/tailwind-map.md` |
| Improving hierarchy inside an established world (assess, set roles, apply, verify) | `references/type-system-method.md` |

The project's own type tokens come first; these references fill the gaps they leave.
