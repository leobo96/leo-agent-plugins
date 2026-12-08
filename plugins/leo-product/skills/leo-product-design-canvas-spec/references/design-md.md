# DESIGN.md from an existing project

Distilled from impeccable (pbakaus/impeccable v4.0.3, Apache 2.0, (c) Paul Bakaus); a rewrite of the model-usable knowledge, not a copy.

Use when capturing the current visual system so agents generating screens stay on-brand. Write it from the built world, not before the build; record what exists, never invent rules.

- **Frontmatter (machine-readable tokens, only tokens the project uses):** `name`, `description`, `colors`, `typography` (family, size, weight, line height, letter spacing per role), `rounded`, `spacing`, `components` (e.g. `button-primary`, `button-primary-hover`). References use `{colors.primary}`; components may reference primitives, primitives may not reference each other. Keep the project's own color format; do not fork the source of truth.
- **Body, canonical order, omit what is irrelevant:** Overview, Colors, Typography, Layout (incl. responsive), Elevation & Depth, Shapes, Components, Do's and Don'ts (durable guardrails only, not task-local refusals).
- **Named rules** (`**The [Name] Rule.** short doctrine`) are more memorable and citable for agents than bullet lists.
- **Process:** find the design assets, auto-extract colors, type and spacing from code, stage the frontmatter, ask the user only for qualitative language, then write. Where Plannix already has `DESIGN.md`, update it rather than regenerate.
