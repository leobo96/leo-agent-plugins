# Checks before exporting a looped animation

Distilled from gstack (MIT) `design-motion`; a rewrite, not a copy. Use for a GIF or video loop of an approved design.

- **Doctrine:** a showcase's motion is the content (each visual gets its story); a website gets one authored motion moment per page. Content never hides behind animation timing: the section renders complete with no script, under reduced motion and before the intro fires; the intro is an enhancement. No bounce and no `scale(0)`: curves never pass 1, only lines and bars grow from zero.
- Rebuild the exact frame first and verify the still against the design before adding motion.
- **Seam:** the first frame of the window equals the frame one cycle later.
- **Empty beat:** every empty-beat frame equals the frame before the start; this catches script state the reset missed.
- **Rest:** the last frame before the dissolve equals the still; a story that leaves an inline `translate(0)` fails, so clear inline styles at rest.
- **Overflow:** outside the mask nothing moves (widen the mask for shadows).
- Export only after all four pass; capture frames deterministically, not from a live clock.
