# DESIGN.md from an existing project

Distilled from impeccable (pbakaus/impeccable v4.0.3, Apache 2.0, (c) Paul Bakaus); a rewrite of the model-usable knowledge, not a copy. Promoted here from the canvas-spec reference when DESIGN.md init became its own skill; the extraction and validation rules below are in-house, proven on a real personal-site DESIGN.md.

Use when capturing the current visual system so agents generating screens stay on-brand. Write it from the built world, not before the build; record what exists, never invent rules.

## Frontmatter (machine-readable tokens)

Only tokens the project uses:

- `name`, `description` - the identity in two or three sentences, including which mode is the base when light/dark both exist.
- `colors` - semantic names (`surface-page`, `text-primary`, `accent-primary`), values verbatim from code in the project's own format; a comment may carry the human name and hex equivalent. Separate `light:` / `dark:` sets when the project remaps tokens per mode.
- `typography` - per role (display, sans, hero, section-heading, body, caption): family, size, weight, line height, letter spacing. Roles reference families; sizes state their breakpoint variants in comments when the code has them.
- `rounded`, `spacing`, `motion` - the scales the code actually uses, no completed-the-pattern additions.
- `components` - e.g. `button-primary`, `button-primary-hover`, built from references: `{colors.accent-fill}`, `{typography.body}`. Components may reference primitives; primitives may not reference each other.

Keep the project's own color format; do not fork the source of truth. A token defined in code but rendered nowhere is recorded and marked dormant in the body, not silently dropped and not presented as live.

## Body, canonical order

Omit what is irrelevant: Overview, Colors, Typography, Layout (incl. responsive), Elevation & Depth, Shapes, Components, Do's and Don'ts (durable guardrails only, not task-local refusals).

- **Named rules** (`**The [Name] Rule.** short doctrine`) are more memorable and citable for agents than bullet lists. Five rules that cover mode precedence, vivid/accent discipline, type voices, layout grammar and elevation beat twenty bullets. A rule the code does not follow is not written; a divergence between brief and code is recorded with the code winning.
- **Colors** states each pairing that carries text with its computed contrast ratio, and any surface restriction ("accent-text-small: light surface only").
- **Components** declares dormant components as dormant, with the decision that would wake them.

## Process

Find the design assets, auto-extract colors, type and spacing from code, stage the frontmatter, ask the user only for qualitative language, then write. Where the project already has `DESIGN.md`, update it rather than regenerate. Full protocol: the `product-context` dependency's init protocol; validation: `references/validation.md`.
