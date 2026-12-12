# Responsive, search, share, performance

Rules written for this repo: the external packages audited for this skill
treat these as afterthoughts, so they are stated here as design constraints,
not extracted knowledge.

## Responsive is recomposition

- Design the phone layout as its own composition: reading order, emphasis
  and the primary action are re-decided, not inherited from desktop by
  stacking. The action the page exists for stays reachable without hunting.
- Check the rendered page at phone, tablet and desktop widths before handoff;
  a layout that only works at the width it was designed at is unfinished.
- Type scales down by role, not by ratio alone: display sizes compress,
  body text never drops below a readable floor, line length stays in range.
- Images crop per width with the subject preserved; tables become lists or
  scroll regions with visible affordance, never silent overflow.

## Search and share are design surfaces

- Title, meta description and social card are written and designed with the
  page: the card image carries the subject, not a logo on a blank ground.
- One `h1` naming the subject; heading order follows the argument, so the
  outline alone reads as a summary. Navigation content exists in the DOM
  even when visually collapsed, for accessibility and indexing alike.
- Canonical URL, language and structured data match what the page actually
  says; metadata that promises more than the page delivers is invented proof.
- Blog and changelog ship a feed; docs pages are copyable as markdown and
  reachable at a `.md` URL where the stack allows.

## Performance budget

- The hero image and the fonts it uses are preloaded; everything below the
  fold loads lazily. No layout shift from late fonts, images or embeds.
- Static content (blog, docs, changelog, pricing) is generated at build time
  with revalidation, not fetched per request.
- Motion respects the budget and the visitor: no scroll hijacking, no
  parallax that does not map 1:1 to scroll, no fade-up choreography on every
  section, intro animation plays once per session at most. Reduced-motion
  preferences disable all of it.
- Effects eligible by kind (see `kind-and-copy.md`) still pay rent: static
  fallback on phones, no main-thread jank on mid-range hardware, and the
  page reads complete with the effect removed.
