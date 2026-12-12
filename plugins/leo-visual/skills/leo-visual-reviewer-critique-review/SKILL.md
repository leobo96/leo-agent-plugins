---
name: leo-visual-reviewer-critique-review
description: Use when asked to review, critique, audit or score the visual layer of a landing, pricing, docs, blog or portfolio page, a slide deck, or an app screen, dashboard or form, or to check whether web or slide output is ready to ship. For app UI the full product verdict also needs the Operate lens in the design-critique dependency.
---

# Visual review

The shared visual critique base for every surface: web pages a visitor
reads or acts on, decks an audience watches in sequence, and app screens a
user operates. It judges what the `web-design` and `slide-design`
dependencies produce, in a fresh context, and it never produces the design
it judges. Builder and reviewer are a pair; neither scores its own work.
Product review is this base potentiated by an Operate lens (usability,
states, completeness), and prototype review is that product review
exercised on behaviour: one visual engine, judged by mode, never two
divergent visual motors.

Foundations are cited, not reinvented: hierarchy and spacing from the
`visual-foundations` dependency, colour and contrast from the
`visual-color` dependency, type from the `visual-typography` dependency.
The project's `PRODUCT.md` (context: audience, job, proof ledger,
anti-goals) and `DESIGN.md` (visual identity: tokens, named rules) are the
brief. The brief wins over every anti-default list in this skill; a
recorded decision is listed as decided, never graded down.

## Boundary

- **Operate verdicts are not this skill alone.** The visual base applies
  to app UI, dashboards, settings and forms in Operate mode, with Operate
  weights and gates; the full product verdict also requires the Operate
  lens in the `design-critique` dependency, which scores task completion,
  states, completeness and PRD traceability and consumes this base through
  the `visual-review` dependency. Do not judge a dashboard by landing
  criteria, or a landing by dashboard criteria: the mode changes weights
  and gates, not the visual motor.
- **Code is out of scope.** Judge the rendered surface and the material.
  Broken links, unsubmitted forms and invisible content are findings
  because the visitor meets them; how the code is organised is not.
- **Fixes are handed off, not applied.** The report names the concrete fix
  for each finding; the builder applies it and a fresh review re-scores.

## 1. Independence first

A review anchored on the making is worth little. When this session built,
fixed or already scored the target, run the whole review in one fresh
subagent that has seen none of it. Brief it with the target, this skill's
path, the brief (`PRODUCT.md` / `DESIGN.md` when they exist), the recorded
decisions and gate waivers, and where to write the report. Never pass your
own findings, scores or preferred direction. Relay its report; add at most
a short note on where you disagree, with evidence.

## 2. Declare the mode before scoring

Mode comes from the surface, not the product, and is declared per section
before any score exists:

| Mode | Surface | The visitor/audience must |
|---|---|---|
| Persuade | landing, pricing, campaign, pitch deck | decide and act |
| Read | docs, blog, changelog, teaching deck | understand |
| Experience | portfolio, gallery, showcase deck | meet the work itself |
| Operate | app UI, dashboard, settings, form, tool | complete a task repeatedly |

Hybrids classify per section: a pricing page with a calculator is Persuade
around an Operate island; the island gets this base in Operate mode plus
the Operate lens from the `design-critique` dependency. A deck's mode
follows its job the same way. Scores are comparable only within a mode
set; say so instead of printing a delta across modes.

## 3. Cold passes before detailed judgement

- **Hero / cover / first task screen first, cold.** Judge the first
  screen (or cover plus first content slide) alone, at phone and desktop
  width for web: does it name the subject, the audience and the job, and
  could it belong to anyone else? In Operate, judge the first task screen
  cold instead: where am I, what can I do, what state is this in, how do
  I get out. Record the takeaway at five seconds and at thirty. "A
  competent company in this field" is a finding, not a taste note.
- **Mirror test.** Swap in a competitor's name and logo. If the page or
  deck still works unchanged, it says nothing specific: that is a concept
  problem, and no amount of polish outranks it. In Operate the mirror is
  weaker by design — conventions are a feature — so it only flags
  identity drift, never conventional layout.
- **Concept veto.** Before scoring craft, judge the concept: right
  audience, one idea only this subject could carry, proof that is real.
  A concept that fails — wrong reader, generic anatomy, invented proof —
  is vetoed: verdict Blocked, score capped, and the fix is a new concept
  or new material, not refinement. Execution scores never rescue a vetoed
  concept. In Operate the equivalent veto is a wrong task model, and it
  belongs to the Operate lens; this base reports the visual evidence for
  it and caps on floor failures only.

Before detailed judgement, run the subtract pass: walk every icon, line,
badge, caption, container and word asking what breaks if it goes; delete
what breaks nothing, then look for the one choice only this subject would
make — a surface with no tells and no point of view is still generic.

## 4. Facts-only lint, then gates

Run the checkable facts first and report them as facts, with no aesthetic
score attached: broken images and links, contrast failures, text below
the legibility floor, overflow past the canvas or viewport, unmarked
placeholders, invented statistics or quotes. Detail and the
red / yellow / collision tiers: `references/gates-and-lint.md`.

Then judge against the three gate tiers the builder worked under. Floor
failures are P0 and block. Reflex defaults (eyebrow above every heading,
one coloured word per headline, identical card grids, gradient text) are
findings unless the decision log records a waiver with a reason; verify
each waiver, and treat a waiver without a reason as a defect and a reason
without a waiver entry as folklore. Finish detail never blocks alone.

## 5. Detector taxonomy

Name the tells with stable rule ids so findings are searchable, waivable
and comparable across reviews: `references/detector-rules.md`. A rule hit
is evidence to look, not a verdict: the brief and the brand can make a
hit deliberate. Ignores are explicit, scoped and reasoned, and a stale
ignore — one whose hit no longer exists — is itself reported.

## 6. Seven-dimension critique

Score the surface on hierarchy, brand consistency, composition,
typography, colour, affordance and information density, each as
observation → problem → fix. Criteria per dimension, including the slide
form of each: `references/critique-dimensions.md`. For decks the same
dimensions read at distance and in sequence: legibility floor, one idea
per slide, action titles that tell the story in order, pacing relief
after dense runs, speaker notes carrying what the slide must not.

## 7. Severity, score, verdict

Severity, one scale: **P0** blocks shipping (floor failure, concept veto,
invented proof); **P1** major (cold pass fails, mirror test fails, a
dimension collapsing); **P2** minor friction with a workaround; **P3**
polish, noted, never graded. Every finding carries ID, severity,
dimension or rule id, where (section or slide, element), evidence,
what is wrong, why it hurts this audience, the concrete fix, and
confidence. Merge duplicates across passes into one finding.

Score, bands, caps, slop grade and the baseline file:
`references/scoring-and-report.md`. Show the arithmetic; never round up
to reach a band.

## 8. Report, blockers, handoff

Report in this order: mode per section and what was not rendered or not
verified; verdict and score with the dimension table; floor pass/fail;
concept veto or its absence; findings P0 first, five to ten well-evidenced
over twenty vague; detector hits waived and unwaived, with stale ignores;
quick wins; decided-not-graded and verified waivers; regression against
the previous baseline when one exists for the same target and mode.

Qualitative blockers — audience, which proof may be claimed, concept
direction, accepting a waiver — are the owner's decisions, not the
reviewer's. After the report and before the fix handoff, put them to the
user with the ask-user capability, one question per blocker, each option
carrying its consequence and score impact, always including the honest
keep-or-defer option. Mechanical fixes are never asked about. An accepted
answer becomes a recorded decision the next review judges by, not against.
