# Technical UI audit (report only)

Distilled from impeccable (pbakaus/impeccable v4.0.3, Apache 2.0, (c) Paul Bakaus); a rewrite of the model-usable knowledge, not a copy.

Use when asked to audit a built web UI. It documents; it does not fix. It is a code-level check, not a design critique (that is `leo-product-design-reviewer-critique-review`).

## Five dimensions, score each 0-4
1. **Accessibility:** contrast under 4.5:1; `prefers-reduced-motion` needs an intentional alternative (a global near-zero kill that destroys feedback is a finding); missing roles, names, states; focus indicators, tab order, keyboard traps; heading hierarchy and landmarks; divs used as buttons; alt text; unlabeled inputs.
2. **Performance:** layout thrash, expensive animation, missing lazy loading, `will-change` overuse, unused imports, needless re-renders (method: `leo-product-eng-reviewer-frontend-load-speed` → `references/performance-method.md`).
3. **Theming:** hard-coded colors, broken or missing dark mode, wrong or mixed tokens, values that ignore theme switches.
4. **Responsive:** fixed widths, touch targets under 44x44 px, horizontal scroll, layouts that break with larger text, missing breakpoints.
5. **Implementation integrity:** repeated shortcuts, design-system drift, misleading or decorative content; check each tool finding in context and call out false positives.

Bands for the total out of 20: 18-20 excellent, 14-17 good, 10-13 acceptable, 6-9 poor, 0-5 critical.

## Report
Start with the integrity verdict, then the score table, a summary, findings by severity, systemic patterns, positives.
- **P0** blocks the task; **P1** major or a WCAG AA violation, fix before release; **P2** minor with a workaround; **P3** polish.
- Each finding: severity, location (file and line), category, user impact, standard violated, concrete fix.
- Group repeats into patterns ("hard-coded colors in 15+ components") instead of 15 findings; keep P3 noise low.

Never report an issue without its impact, never give a generic fix, never skip positives, never mark everything P0.
