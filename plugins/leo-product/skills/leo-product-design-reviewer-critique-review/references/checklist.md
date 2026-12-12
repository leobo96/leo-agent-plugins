# Operate evidence checklist (~80 items feeding the visual base and the Operate lens)

From gstack leo-design-review's methodology and hard rules (MIT, © 2026 Garry Tan). Apply on every screen in scope. Categories 1–4 and 6–7 gather evidence for the visual base dimensions (hierarchy/composition, typography, colour, density, affordance); categories 5, 8 and 10 and the goodwill/trunk checks feed the Operate lens. Findings carry severity P0–P3 plus dimension or heuristic — there is no separate craft-category score.

## Rendered leo-design-system probe

Run in the page (Chrome `javascript_tool`, Playwright `browser_evaluate`; inside the artboard frame when reachable, else read its CSS):

```js
JSON.stringify({
  fonts: [...new Set([...document.querySelectorAll("*")].slice(0, 500).map(e => getComputedStyle(e).fontFamily))],
  colors: [...new Set([...document.querySelectorAll("*")].slice(0, 500).flatMap(e => [getComputedStyle(e).color, getComputedStyle(e).backgroundColor]).filter(c => c !== "rgba(0, 0, 0, 0)"))],
  headings: [...document.querySelectorAll("h1,h2,h3,h4,h5,h6")].map(h => ({ tag: h.tagName, text: h.textContent.trim().slice(0, 50), size: getComputedStyle(h).fontSize })),
  smallTargets: [...document.querySelectorAll("a,button,input,[role=button]")].filter(e => { const r = e.getBoundingClientRect(); return r.width > 0 && (r.width < 44 || r.height < 44); }).map(e => ({ tag: e.tagName, text: (e.textContent || "").trim().slice(0, 30), w: Math.round(e.getBoundingClientRect().width), h: Math.round(e.getBoundingClientRect().height) })).slice(0, 20)
})
```

## Goodwill reservoir (track across each flow)

Start at 70/100. Drains: hidden info the user wants −15; interstitials or forced tours −15; format punishment −10; unnecessary info requests −10; sloppy appearance −10; each ambiguous choice −5; a button that lands somewhere other than its label promised −10. Fills: top tasks obvious +10; graceful error recovery with a specific fix +10; upfront about costs and limits +5; each saved step (smart default, direct link) +5; apologizes when things go wrong +5. Report one line per step; below 30 critical, 30–60 needs work, above 60 healthy. The biggest drains and fills become findings.

## Classify first

Name the mode before judging a pixel. The mode is what the visitor's win looks like on THIS surface, not what the product is.
- **PERSUADE** (landing, marketing, pricing, campaigns): they decide and act; leo-design is the product. Apply Landing page rules.
- **OPERATE** (app UI: dashboards, settings, editors, tools): they finish a task; scanability and native expectations beat expression. Apply App UI rules.
- **READ** (docs, articles, guides, changelogs): they understand something. Apply Read rules.
- **EXPERIENCE** (portfolios, galleries): they are inside the work. Apply Experience rules.
- **HYBRID**: classify per section.

## 1. Visual hierarchy & composition
- Clear focal point? One primary CTA per view?
- Eye flows naturally top-left to bottom-right?
- Visual noise: competing elements fighting for attention?
- Information density right for the content?
- Z-index clarity: nothing unexpectedly overlapping?
- Above the fold communicates purpose in 3 seconds?
- Squint test: hierarchy still visible when blurred?
- White space intentional, not leftover?

## 2. Typography
- Font count ≤3
- Scale follows a ratio (1.25 or 1.333)
- Line-height ~1.5× body, 1.15-1.25× headings
- Line length comes from the column, not a cap in a card (DESIGN.md Column Measure Rule); running-text leading 1.4 or more (TYPE-003)
- No skipped heading levels
- ≥2 weights used for hierarchy
- No banned fonts (Papyrus, Comic Sans, Lobster, Impact, Jokerman, Bleeding Cowboys, Permanent Marker, Bradley Hand, Brush Script, Hobo, Trajan, Raleway, Clash Display, Courier New)
- Overused display face (Inter, Roboto, Arial, Helvetica, Open Sans, Lato…) → `[overused-font]`; as body/UI on Operate or Read it passes when DESIGN.md says so
- Curly quotes, `…` not `...`
- Body ≥16px (app UI at 14px passes when the leo-design system sets it); captions/labels ≥12px

## 3. Color & contrast
_Token contrast, focus rings, states, spacing/radius scales, motion timing and touch sizes come from the component library; see the `setup` reference item 6. Judge only what composition adds._
- Palette coherent (≤12 distinct non-gray color values on the built page; non-neutral hues per canvas board are COLOR-002)
- No color-only encoding; no red/green-only pairs
- Neutrals consistently warm or cool
- Dark mode (if present): elevation not inversion, off-white text, accent desaturated 10-20%, `color-scheme: dark`

## 4. Spacing & layout
- Grid consistent at all breakpoints
- Alignment consistent, nothing off-grid
- Rhythm: related items closer, sections further apart
- Max content width set
- `env(safe-area-inset-*)` for notches
- URL reflects state (filters, tabs, pagination)
- Flex/grid for layout, not JS measurement
- Breakpoints 375 / 768 / 1024 / 1440

## 5. Interaction states
- Loading skeletons match real layout
- Empty states: warm message + primary action (not "No items."); an empty action-queue section disappears instead (`leo-product-design-ui-prototype-design`)
- Errors: specific + the fix/next step
- Success confirmed, auto-dismissed
- **Mindless choice audit:** every decision point is an obvious click; one that needs thought is HIGH

## 6. Responsive
- Mobile layout makes leo-design sense, not stacked desktop columns
- No horizontal scroll at any width
- Images responsive (srcset/sizes/containment)
- Navigation collapses appropriately
- Forms usable on mobile (input types, no autofocus)
- No `user-scalable=no` / `maximum-scale=1`

## 7. Motion
- Every animation communicates something
- One authored motion moment per page, from an already-visible default

## 8. Content & microcopy
- Specific button labels ("Save API key", not "Submit")
- No placeholder/lorem in production
- Truncation handled
- Active voice
- Loading text ends in `…`
- Destructive actions confirm or offer undo
- Happy talk: flag it and report "This page has X words. Y (Z%) are happy talk."
- Instructions longer than one sentence mean the leo-design failed: flag both

## 9. AI slop

Judged by the shared visual base: detector taxonomy, cluster counting,
reasoned ignores and slop grade live in the `visual-review` dependency.
Do not maintain a second tell list here. Operate-only tells filed here:
every secondary action hidden in a modal, and only the happy path
designed (also a STATES completeness finding).

## 10. Performance as leo-design
- LCP <2.0 s (apps), <1.5 s (informational)
- CLS <0.1
- Skeletons match content
- Images lazy, sized, modern formats
- `font-display: swap`, preconnect; no visible FOUT

## Hard rejection (flag if ANY apply)
1. Generic SaaS card grid as first impression
2. Beautiful image, weak brand
3. Strong headline, no clear action
4. Busy imagery behind text
5. Sections repeating the same mood statement
6. Carousel with no narrative purpose
7. App UI made of stacked cards instead of layout

## Litmus checks (YES/NO, report all 7)
1. Brand/product unmistakable in the first screen?
2. One strong visual anchor?
3. Understandable by scanning headlines only?
4. Each section has one job?
5. Are the cards actually necessary?
6. Does motion improve hierarchy or atmosphere?
7. Would it feel premium with all decorative shadows removed?

## Rules by mode

Mode criteria live in the visual base (Persuade, Read, Experience,
Operate declared per section). Operate residue: calm surface hierarchy,
dense but readable, minimal chrome; workspace, navigation and secondary
context with one accent; no dashboard-card mosaics, thick borders,
decorative gradients or ornamental icons; utility copy (orientation,
status, action); cards only when the card IS the interaction; section
headings say what the area is or does.
