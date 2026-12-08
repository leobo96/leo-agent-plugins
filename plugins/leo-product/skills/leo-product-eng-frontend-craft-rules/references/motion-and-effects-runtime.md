# Motion and advanced-effects runtime

Distilled from impeccable (pbakaus/impeccable v4.0.3, Apache 2.0, (c) Paul Bakaus); a rewrite of the model-usable knowledge, not a copy.

Use when implementing motion or an ambitious effect. Whether to animate is decided by `leo-product-design-ui-motion-rules` → `references/motion-thesis.md`.

- **Runtime choice:** CSS transitions and keyframes for state; Web Animations API or the project's existing motion library for interruption, sequencing and dynamic values; View Transitions or FLIP for continuity; scroll-driven animation only when the scroll relationship carries meaning. No new dependency for an effect the stack already expresses.
- **Safety:** content visible in the default state so failed scripts never hide the page; avoid casually animating `width`, `height`, `top`, `left`, margins; bound blur, filter, shadow, canvas and shader work to isolated regions; `will-change` only as a targeted hint; stop nonessential loops offscreen or hidden; no autoplay sound without opt-in.
- **Toolkit by goal:** morphing between states (View Transitions, `@starting-style`, springs); scroll-bound (`animation-timeline: scroll()`); beyond CSS (WebGL, WebGPU with a WebGL2 fallback, Canvas and OffscreenCanvas in a Worker, SVG filters); data at scale (virtual scrolling, canvas or WebGL charts, animated data transitions); animating typed values (`@property`); heavy work off the main thread (Web Workers, WASM).
- **Discipline:** every technique degrades gracefully (`@supports`, feature detection, a CSS-only fallback that still looks good); target 60 fps and simplify below 50; lazy-initialize heavy resources near the viewport; pause offscreen rendering; test on a mid-range device.
- **Extraordinary is contextual:** on functional UI the wow is feel (a dialog morphing from its trigger, 100k rows smooth, instant optimistic save), not particles on a settings page. Propose 2-3 directions with trade-offs before building a spectacular effect; one focal moment, never several; never use technical ambition to hide weak fundamentals.

Curves, springs, interruptibility and debugging live in `leo-product-design-ui-motion-rules` → `references/animation-techniques.md`.
