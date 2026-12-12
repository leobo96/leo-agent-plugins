# Common init protocol (PRODUCT.md and DESIGN.md)

Canonical home of the protocol both context-init skills follow. The DESIGN.md
init consumes it through the `product-context` dependency; do not fork a
second copy - amend here.

## Sequence

Three layers, top down: context (PRODUCT.md) → visual identity (DESIGN.md)
→ surface discipline (web / slide / UI / copy). For a web project, init
PRODUCT.md first and DESIGN.md second. For an existing product with settled
context, either file may be initialised alone; say which layer is being
recorded and what it assumes from the layer above.

## Steps

1. **Inspect the project before asking anything.** Code, README, docs,
   existing copy and design assets, decision logs, and the live site when
   one is named. Build an evidence list: every fact the output will state,
   with the file or page it came from. Inference from evidence is the
   default; the interview is the exception.
2. **Classify what is missing.** Inferable gaps are filled from evidence and
   marked as inferred in the report. Qualitative gaps - intent, audience
   priority, what success means, qualitative language for a look - go to the
   user through ask-user, one question per gap, recommended option first.
   Factual gaps nobody can close now become placeholders (step 4).
3. **Update rather than regenerate.** If the file exists, it is the starting
   point: reconcile each section against current evidence, keep settled
   decisions verbatim unless the user reopens them, and report every
   divergence found between the file, the brief and the built project.
   Where brief and code disagree, code wins for what exists; the divergence
   is recorded, not silently resolved in the brief's favour.
4. **Placeholders, never invented facts.** A missing fact is written as
   `[DA COMPILARE: <what is missing and who can supply it>]` in place, and
   listed again in the final report. No fabricated metrics, testimonials,
   customers, capabilities, token values or contrast numbers - a number
   appears only when it was measured or read from the project.
5. **Validate before handoff.** PRODUCT.md: every claim traceable to the
   evidence list, every surface has a declared mode, anti-goals present.
   DESIGN.md: frontmatter parses, every `{...}` reference resolves, every
   token value verbatim from the project's code, declared contrast pairings
   computed numerically. A validation that was not run is reported as not
   run, never implied.
6. **Register in the project's own keys.** If the repo vocabulary defines
   keys for these documents (`Design system doc` for DESIGN.md, the
   product-knowledge key for PRODUCT.md), point them at the created files.
   Never invent a parallel registry or a second source of truth.
7. **Independent review, always.** The builder never validates its own
   output. DESIGN.md goes to the parallel visual reviewer, PRODUCT.md to
   the PM or design reviewer, in a fresh context, with the evidence list
   and placeholder list attached. Qualitative blockers from the review go
   to the user before pointwise fixes.

## Report shape

Sources read; what was inferred vs asked vs left as placeholder (with
owners); divergences recorded and which side won; validation actually run;
review handoff target. Nothing in the report claims a check that did not
happen.
