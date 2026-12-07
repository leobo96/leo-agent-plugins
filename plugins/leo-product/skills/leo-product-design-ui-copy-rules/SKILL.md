---
name: leo-product-design-ui-copy-rules
description: Use when writing or reviewing user-facing copy, translation/glossary content, or Italian copy. The designer's voice, tone and language conventions for UI copy.
---

# UI copy rules

## Voice and tone
- **Copy is interface.** Every label, CTA, empty state and tooltip is a design decision, not an afterthought. Write for scanability: front-load the important word, avoid noun strings, keep sentences short.
- **One voice per repo.** Match the repo's established tone (formal / friendly / technical) across all modules. Don't invent a second voice for one feature.
- **Labels and actions use imperative verbs.** Button CTAs start with a verb (Continue, Save, Cancel, Review). Field labels are nouns (Email address, Shipping date), not questions.

## Italian copy
- **Curly apostrophe in Italian copy** (`leo-check-italian-apostrophe`): when the repo's `Copy language` is Italian, a straight apostrophe between letters in glossary/locale copy should be curly (`’`). Ignore if it is code or a comment. Active only when `Copy language` is `italian`, `it` or `italiano`.
- **Tone-sensitive sentences stay local.** Empty states, tooltips, legal copy — these are written per-language, not shared across modules.

## Visual review
- **For a NEW leo-design under discussion** (options, layouts), build one canvas artifact with an artboard per option, never ASCII mockups.
- **For changes already implemented**, review the running UI: hover, focus, viewport resizing, sibling stories. Compare against the canvas spec, not memory.
- **Screenshot only when an image is asked for** or for a PR attachment; otherwise link the running Storybook.
