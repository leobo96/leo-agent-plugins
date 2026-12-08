# Measure-first performance method

Distilled from impeccable (pbakaus/impeccable v4.0.3, Apache 2.0, (c) Paul Bakaus); a rewrite of the model-usable knowledge, not a copy.

Use when reviewing or fixing a slow page or interaction. The bottleneck comes from a measurement, never from a checklist.

1. **Measure first:** LCP (< 2.5 s), INP (< 200 ms), CLS (< 0.1), bundle size, request waterfall, frame rate. Use a real device and a throttled network, not fast desktop Chrome. Name what is slow (load, interaction, animation), why, and who is affected.
2. **Fix the biggest bottleneck first;** skip micro-optimizations while a major one stands.
3. **Loading:** right-sized and modern images (`srcset`, `loading="lazy"` below the fold only, never above it); route and component code splitting; drop unused dependencies; `font-display: swap`, subset and preload critical fonts; preload critical assets.
4. **Rendering:** no read/write interleaving of layout properties in loops (batch reads, then writes); `content-visibility: auto` or virtual lists for long lists; flatter DOM; reserve space (`aspect-ratio`, explicit sizes) so nothing shifts.
5. **Animation:** move with `transform` and `opacity`; avoid casually animating `width`, `height`, `top`, `left`, margins; `will-change` only as a targeted hint on a known-expensive animation, never baseline; bound blur, filter and shadow areas.
6. **Network:** paginate, request only needed fields, cache headers and compression, remove unused third-party scripts.
7. **Re-measure** before and after; confirm no regression in function or accessibility, and that it feels faster.

Never lazy-load above-the-fold content, and never trade accessibility for speed. Project data-flow rules: `references/data-flow.md`.
