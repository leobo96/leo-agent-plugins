---
name: leo-visual-slide-design-rules
description: Use when designing, restyling or auditing a slide deck or presentation - cover, section dividers, action titles, diagrams, pacing, speaker notes. Not for a landing or web page, and not for app UI.
---

# Slide design

A deck is a fixed-canvas sequence judged at distance and in order: the
audience holds one idea at a time, cannot scroll back, and reads whatever
the presenter leaves on screen. That is a different discipline from a web
page (scroll, self-paced, judged in the first screen) and from product UI
(repeated tasks, states, coherence). Classify first: if the surface scrolls
or operates, it is not a deck.

Foundations come from the `visual-foundations` dependency (hierarchy,
spacing, surfaces), the `visual-color` dependency and the
`visual-typography` dependency. This skill owns what is specific to the
deck: sequence, action titles, diagram-first evidence, distance legibility,
pacing and speaker notes. The project's design system and tokens win where
they already decide colour, type and shape; fill gaps, do not reopen
settled choices, and never choose a palette or typeface before the system
is resolved.

## 1. Context before composition

- **Read `PRODUCT.md` when it exists** - audience, job, proof ledger,
  anti-goals. It is the context layer every surface consumes; a deck
  without it invents its audience. When it is absent, answer the audience
  questions explicitly before any slide: who, the one main message, three
  to five supporting points, the action wanted.
- **Resolve the design system before any colour or typeface:** the repo's
  `Design system doc` key (`DESIGN.md` when unset) names the tokens; read
  that source and say which wins on a conflict. No system: say the deck
  carries no installed system and use the tokens document alone.
- **Never invent a statistic, quote or logo.** Unknown figures are marked
  placeholders, listed in the report; missing proof cuts the claim, not
  the honesty.

## 2. Direction as artefacts, not adjectives

- When the look is genuinely open, **show directions as real artefacts** -
  a cover plus one content slide per direction, rendered - never as a
  textual menu of styles the user must imagine. Directions differ in
  structure and material, not only in palette; stop and let the user pick
  before building the deck.
- **Borrow one layer from a reference, not the whole outfit:** name the
  single layer taken (grid, type scale ratio, colour proportion, diagram
  grammar), measure it from the reference, and check the result side by
  side against it. A reference is evidence, not a template.
- **Brand assets before colour values:** ask for guidelines, logo and
  existing screenshots first; extract colours from real assets, never from
  memory of what a brand "probably" uses. Detail:
  `references/directions-and-lint.md`.

## 3. Outline: story before slides

Read `references/clarity-presentation-design.md` and
`references/storytelling-agent-slides.md` first.

- Open with the main idea the audience must hold, not with background.
  Order the story with the Pyramid Principle or SCQA.
- Every content slide title is an **action title**: a complete sentence
  stating the so what, never a topic label. If the titles read in sequence
  do not tell the story alone, the outline is wrong.
- **One idea per slide**, one slide per role, topic or decision; at most
  five items in a list. Prefer an assertion with visual evidence to
  bullets.
- **Diagram or chart first.** For every structure, flow, matrix, layering
  or number, plan the diagram before any list, starting from the repo's
  own diagrams when they exist. Detail: `references/diagrams-and-charts.md`.
- Decision decks: slide 1 is the results summary, slide 2 the problem with
  its constraint, then evidence in a straight line to the recommendation
  as the last main slide; rejected options go to an appendix or are left
  out, never interrupting the line.
- **Pacing is designed, not accumulated:** alternate density (a divider or
  a single-statement slide after every dense run), put long tables near
  the end and split any that would overflow the canvas, and write speaker
  notes for what the slide must not carry - the caveat, the source, the
  transition sentence. Notes are part of the design, not an afterthought.

## 4. Compose for distance

- Pick layouts from `references/layout-presentation-design.md` (full
  statement, split, metrics, section divider): impact comes from scale,
  with four levels of text contrast. Its example colours and font are
  ignored; every colour, radius and weight comes from the design system,
  scaled up for the presentation canvas. No off-palette accent, no shadow
  where the system says flat.
- **Legibility floor:** body text readable from the back of the room,
  contrast checked on the actual ground, no meaning carried by colour
  alone. A slide that needs squinting is two slides.
- Section dividers: a dark slide with only the section name as a large
  heading - no eyebrow, lede, footer or illustration - before every
  section after the first, when the system reserves dark grounds for
  brand moments.
- One illustration per role, actor or concept slide: a flat tile in the
  system palette drawn from the role's job. Illustrations never carry
  text or data. Recipe: `references/illustrations.md`.
- **Informative depth over minimal-text theatre:** a teaching or evidence
  deck may be dense when the density is structured - action title,
  diagram, source line, notes carrying the rest. Stripping a slide to a
  poster slogan destroys the information the audience came for.

## 5. Lint facts, then hand off for review

- **Facts-only lint before any aesthetic judgement:** broken or missing
  images, text below the legibility floor, contrast failures, overflow
  past the canvas, placeholder figures still unmarked, titles that are
  topic labels, slides with more than one message, diagram ratio (fewer
  than one slide in three carrying a diagram or chart means structures
  are being described in bullets). These are checkable facts; report them
  as facts, with no aesthetic score attached. Detail:
  `references/directions-and-lint.md` and
  `references/common-mistakes-agent-slides.md`.
- **Look ledger:** record what the deck looks like (ground, palette, type
  roles, layout skeleton) so the next deck can deliberately differ;
  decks that are each fine alone and identical together are a system
  failure, not consistency.
- **Never score your own deck.** The output goes to independent review
  through the `visual-review` dependency, the parallel reviewer for
  communication surfaces; a fresh-context reviewer gets the last word.
- **Report** the audience and main message, which design system and
  source were used, placeholder figures, lint findings fixed and left,
  and what was not rendered or not verified.
