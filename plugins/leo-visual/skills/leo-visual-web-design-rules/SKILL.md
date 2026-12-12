---
name: leo-visual-web-design-rules
description: Use when designing, redesigning or auditing a web surface a visitor reads or acts on - landing, pricing, docs, blog, portfolio, personal site. Not for app UI, dashboards or forms, which are product design.
---

# Web design

Design for surfaces a visitor meets once and judges fast: the page must make
someone understand, trust, read or act. That is a different discipline from
product UI, where a returning user completes tasks and coherence beats
expression. Applying dashboard criteria here produces timid pages; applying
page criteria to a dashboard produces unusable ones. Classify first, design
second.

Foundations come from the `visual-foundations` dependency (hierarchy, spacing,
surfaces), the `visual-color` dependency and the `visual-typography`
dependency. This skill owns what is specific to the web surface: mode,
macrostructure, narrative order, proof, and the gates below. The project's own
tokens and design system win where they already decide; fill gaps, do not
reopen settled choices.

## 1. Classify the surface

- **Mode from the surface, not the product.** Persuade (landing, pricing,
  campaign: the visitor decides and acts), Read (docs, blog, changelog: the
  visitor understands), Experience (portfolio, gallery: the work itself leads).
  A tool's landing page is Persuade; a fashion house's docs are Read.
- **Hybrids classify per section.** A pricing page with a calculator is
  Persuade around an Operate island; design each section by its primary job
  and say so in the plan.
- **Operate is out of scope.** Dashboards, settings, forms and app screens go
  to the `designer` dependency; do not import page expression into them.
- Detail: `references/surface-modes.md`.

## 2. Inventory the material before choosing a look

- **Ask once for the real material** - photographs, screenshots, numbers,
  testimonials, logos - and record what is real, what is a stand-in and what
  is absent. Nothing is invented to fill a layout: no fabricated metrics,
  quotes, customers or social proof. Missing proof becomes a marked
  placeholder or the section is cut.
- **Copy before markup.** Write the actual words first, with one hard fact in
  the first screen. A layout designed around lorem-shaped text collapses when
  real copy arrives.
- **Classify the kind** (software, tech, product, service, place, gaming):
  the kind decides what may lead - product UI and diagrams for software,
  photographs and type for places and services - and which effects are even
  eligible. Detail: `references/kind-and-copy.md`.

## 3. Plan, then attack the plan

- **Token plan before code:** 4-6 named colours, typefaces with roles, one
  layout concept per section in a sentence, and the one idea only this
  subject could carry.
- **Counterfactual test:** if a similar brief for a different subject would
  land on the same plan, the plan is a default, not a choice. Revise the free
  axes; keep whatever the brief pinned - the brief always wins over any
  anti-default list.
- **Macrostructure before styling:** choose the page anatomy from the
  visitor's job (book, buy, subscribe, read, compare) and let the closing
  section land on that action. Two pages in the same visual material must
  still differ in structure.
- Detail: `references/anti-defaults.md`, `references/macrostructure-and-gates.md`.

## 4. Build under gates

- **Floor gates never ship broken:** contrast, visible focus, reduced motion,
  no invented facts, no broken phone layout. No waiver exists for these.
- **Reflex gates** name the defaults a model falls into (eyebrow above every
  heading, one coloured word in the headline, identical card grids, a signup
  form ending every page). A build may overrule one only with the reason
  recorded in the decision log.
- **Finish checks** (spacing rhythm, alignment, image treatment) are craft
  detail: fix what is cheap, never block a ship on them alone.
- **Hero first, reviewed cold:** build and render the first screen alone and
  judge it before the rest of the page exists; the hero carries the subject's
  most characteristic thing, not a generic stat block.
- **Redesign preserves wiring:** record links, fields, handlers and headings
  before, verify none went missing after; refinement preserves identity,
  redesign replaces it - never polish a discarded look.
- Detail: `references/macrostructure-and-gates.md`.

## 5. Responsive, share, performance

- **Responsive is recomposition,** not shrinking: reading order, emphasis and
  the primary action are re-decided per width, checked at phone width first.
- **Share and search are design surfaces:** title, description, social card
  and heading structure are designed with the page, not appended after.
- **Performance is a design budget:** preload the hero image and fonts,
  generate static content at build time, no scroll hijacking or fade-up
  choreography. Detail: `references/responsive-seo-share.md` and
  `references/marketing-pages.md` (motion restraint, docs/blog mechanics,
  CTA by login state).

## 6. Hand off for independent review

- **Never score your own page.** The output goes to independent review
  through the `visual-review` dependency, the parallel reviewer for
  communication surfaces; a fresh-context reviewer gets the last word,
  hero included. Operate islands inside the page go to the
  `design-critique` dependency instead.
- **Report** the mode per section, the material inventory (real / stand-in /
  absent), gate waivers with reasons, and what was not verified on a real
  render.
