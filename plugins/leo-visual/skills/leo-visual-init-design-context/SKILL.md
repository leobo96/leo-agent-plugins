---
name: leo-visual-init-design-context
description: Use when initializing or updating a project's DESIGN.md visual identity layer - token frontmatter plus canonical body of named rules - extracted from real code and assets. Not for designing or reviewing a page or deck, or inventing a brand.
---

# Init DESIGN.md

DESIGN.md is the visual-identity layer of the three-layer model: **context**
(the `product-context` dependency writes PRODUCT.md: who, why, proof) →
**visual identity** (this skill: tokens and visual rules) → **surface
discipline** (the `web-design`, `slide-design` and product UI work that
consumes both). For a web project, PRODUCT.md comes first: identity is
declared knowing for whom and why. This skill records the identity a
project already has so agents generating screens stay on-brand; it does not
design a new one.

## Common init protocol

Canonical text: the `product-context` dependency's init protocol. Short
form, identical in spirit: inspect the project first (CSS, tokens, assets,
live surfaces) and infer; ask the user only qualitative gaps (the language
for a look, which of two live variants is canonical) through ask-user;
missing facts become marked `[DA COMPILARE: ...]` placeholders, never
invented values; an existing DESIGN.md is updated and reconciled, never
regenerated; validate, register, and hand off to independent review -
never self-validate.

## Extract, do not invent

Format and section guidance: `references/design-md.md` (promoted from the
canvas-spec reference distilled from Impeccable; attribution there).
Validation mechanics: `references/validation.md`.

- **Tokens verbatim from code.** Every colour, size, radius and spacing
  value in the frontmatter is copied from the project's CSS or token files
  in the project's own format (oklch stays oklch). A value that cannot be
  found in code does not enter the file; it becomes a placeholder or is
  dropped. Keep one source of truth: DESIGN.md records the code, it does
  not fork it.
- **Only tokens the project uses.** Frontmatter carries `name`,
  `description`, `colors`, `typography` per role, `rounded`, `spacing`,
  `motion` and `components` where they exist. References use
  `{colors.primary}` form; components may reference primitives, primitives
  may not reference each other. Light and dark token sets are both recorded
  when the project has both, with which one is the base stated as a rule.
- **Canonical body, named rules.** Overview, Colors, Typography, Layout,
  Elevation & Depth, Shapes, Components, Do's and Don'ts - omit what is
  irrelevant. Doctrine is written as named rules (`**The [Name] Rule.**`)
  because agents cite and obey named rules better than bullet lists.
  Foundations vocabulary comes from the `visual-foundations`,
  `visual-color` and `visual-typography` dependencies; this skill owns
  capturing the project's instance of them.
- **Divergences recorded, code wins.** Where brief, canvas or an older doc
  disagrees with the built code, the code is what exists: record the
  divergence in the file or the report, with the losing source named.
  Dormant tokens and components - defined in code, rendered nowhere - are
  declared dormant, so nobody builds on them by accident.
- **Contrast computed, not asserted.** Every declared text/background
  pairing is computed numerically and stated with its ratio; a pairing
  that was not computed is not declared. Colour values that only pass on
  one surface say so next to the token.

## Register and hand off

- **Repo keys:** point the project's `Design system doc` key
  (`repo-vocabulary` dependency) at the created DESIGN.md when that key
  exists; consumers already read it as "DESIGN.md when unset", so the file
  in the project root is discoverable even before registration.
- **Reviewer:** this skill is a builder; its parallel reviewer is the
  `visual-review` dependency, fresh context, judging the file against the
  code it claims to record. The builder never scores its own extraction.
- **Report:** sources read, tokens extracted vs placeholder, divergences
  and which side won, dormant tokens, validation actually run (YAML parse,
  reference resolution, contrast computations), review handoff target.
