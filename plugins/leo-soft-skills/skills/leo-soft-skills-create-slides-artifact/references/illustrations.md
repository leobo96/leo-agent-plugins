# Slide illustrations

Recipe for the one-illustration-per-role rule in `leo-soft-skills-create-slides-artifact`.

## Style
- One 280 by 280 tile, rounded 24, flat fill from the design system (a tint on light slides, a raised night tone on dark ones). No gradients, no shadows.
- Shapes only: rectangles, circles, lines, paths. Stroke width 6, round caps and joins, ink colour from the system.
- One accent colour for the single thing that matters (the hub, the check, the pen). Everything else is ink on the tile.
- Draw the job, not a mascot: routing hub for an orchestrator, checklist for a product lead, canvas and pen for a designer, magnifier for a design reviewer, code window for a coder, code window with a check badge for a code reviewer, one person with role tiles for an impersonator, pipeline for a release manager, alert triangle for triage, gear for developer experience, shield with check for a sign-off gate.
- Do not mix in an icon library the design system does not allow. Hand-drawn shapes in the palette are fine.

## Limits from the slide format
- Inline `<svg aria-label="Illustration: ...">` with `width`, `height` and a matching `viewBox`, 52 KB at most, no `<text>`, no script, no external references.
- Pin it as a direct child of the section: `position:absolute;left:1512px;top:128px`, so it stays inside the 128 px margins.
- Narrow the heading and lead on that slide so they stop before the tile (a `withart` class on the section with `width:1280px` on both).
- Keep the tile bottom above the first card row, about 410 px from the top for a two-line lead.

## Variants
- Light slide: tint tile, white shapes, accent for the key element.
- Dark slide: raised night tile, night-filled shapes with light ink strokes, light accent.
- Tinted statement slide: white tile.

## Check
- Every illustrated slide has an `aria-label` that says what the picture shows.
- No colour outside the design system. Search the slide files for hexes the system does not list.
