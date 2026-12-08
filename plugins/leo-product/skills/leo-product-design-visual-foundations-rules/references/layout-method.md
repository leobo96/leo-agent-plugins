# Layout method

Distilled from impeccable (pbakaus/impeccable v4.0.3, Apache 2.0, (c) Paul Bakaus); a rewrite of the model-usable knowledge, not a copy.

Use when a screen's structure is wrong: reading order, grouping, rhythm, density, responsive behavior. Diagnose before moving boxes.

## Diagnose (with rendered evidence)
- **Squint test:** blurred, can you still see the primary element, the secondary one and the major groups in order?
- **Grouping:** related items close, groups separated; containers must not compensate for weak proximity.
- **Rhythm:** tight and generous intervals in deliberate contrast, not one spacing value repeated.
- **Structure:** repeated cards or columns only when the content is truly equivalent, not a framework default.
- **Density:** fits use frequency and decision complexity (tools stay stable and dense; marketing may be asymmetric).
- **Adaptation:** what reorders, collapses, wraps or scrolls at narrow, mid, wide, zoomed and translated sizes; DOM and focus order match the visual order.
- **Extremes:** long content, empty states, sticky elements, overlays, safe areas, small touch targets.

## Name the spatial thesis first
Primary reading path, what groups together, what leads and what supports, target density, how structure changes across sizes and content extremes. Pick the simplest model that expresses it.

## Apply
- Group by meaning with proximity before adding boxes or decoration.
- Use the project's spacing scale (a 4-unit base gives the useful middle steps); `gap` for sibling rhythm.
- Hierarchy follows product priority; responsive means structural change (reorder, collapse, reveal), not shrinking.
- Prefer container-aware components when one component appears in several contexts.
- Keep touch targets usable even when the visible mark is small; depth only to show state or hierarchy; optical fixes only after seeing the render.
- Repeat to build recognition; break the pattern only when content or priority changes.

## Verify
Squint test passes, the path holds at every size, keyboard and touch order match the visual order, and each check is answered with evidence, not "yes".
