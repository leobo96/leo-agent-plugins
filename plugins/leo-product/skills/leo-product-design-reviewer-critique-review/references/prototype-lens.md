# Prototype lens (the visual review, potentiated by behaviour)

The prototype review is not a disjoint lens: it is the product review — shared visual base plus Operate lens — exercised on superior evidence. A canvas board promises what loading, empty, error and
success states look like; the interactive prototype shows them. So when a
prototype exists, the prototype reviewer owns the whole usability score — the
rendered lens exercised through the real states, plus the behavioural
heuristics only behaviour can show. Superior evidence replaces the stills; it
is never averaged with them. When no prototype exists, nothing changes:
canvas/static/built modes score as before and the behavioural heuristics stay
n/a by mode.

## Trigger

Run the prototype lens only when BOTH hold:

- the target has at least one real flow (a form, a multi-step flow, a
  destructive action, an error path, a shortcut or help surface);
- an interactive prototype artifact exists, built by
  `leo-design-prototype-builder`, with a mechanics ledger the reviewer can
  read.

Static sites, still canvases and targets without flows do not trigger it:
their behavioural heuristics are n/a by mode (scoring-modes.md), and running
the lens would add cost for nothing to judge.

## Who runs it

A fresh `leo-design-prototype-reviewer` subagent, briefed with: the prototype
artifact, its mechanics ledger, the flow list, this skill's path, and
references/usability.md. Never pass it your own findings or scores. It returns
all ten heuristic scores (0–4 each), the seven visual dimension scores at Operate weights, and findings in the standard shape, in two
separate sections: the visual pass first, the behavioural pass second
(anti-halo order — a flow that feels good must not inflate how it looks, or
the reverse). Merge in §8.

## What it owns, and the lines with the other lenses

- Prototype lens: all ten heuristics plus V. Visual pass — the shared base
  (the `visual-review` dependency, Operate mode: detector, gates, seven
  dimensions) exercised through the states the
  user actually passes through: loading, empty, error, success, long content,
  narrow viewport. A state it could not reach is reported unexercised, never
  assumed fine. Behavioural pass — H3, H5, H7, H9, H10, keyboard and focus as
  experienced, interaction states, error flows end to end. Visual foundations
  load through the `visual-foundations`, `visual-color` and
  `visual-typography` dependencies so findings cite the rule they break.
- Design reviewer (when this lens runs): what the prototype cannot judge
  about itself — spec completeness, PRD traceability, canvas↔prototype drift.
  Its findings merge into the list; it does not re-score the visual. When the
  lens does not run, the rendered lens and U are the design reviewer's as
  before.
- Code lens (eng reviewer): markup, ARIA, structure, performance. If a defect
  is visible in the prototype AND in the code, file it once, under the lens
  that saw it first, and cross-reference the other — never two findings for
  one defect.

The agents do not aggregate: this is a hierarchy by evidence, and the
builder/reviewer pairs stay as they are.

## Merge rule (SKILL.md §8)

When the prototype lens ran, U = (the prototype reviewer's ten heuristic
scores) / applicable max and V = its seven dimension scores at Operate
weights, both as %. The design reviewer's stills-based visual judgement
does not enter U or V and is not averaged in. A heuristic the lens did
not exercise is n/a (not a 3) and renormalizes the max; a heuristic capped by
a finding on its subject stays capped. The lens's findings merge into the
finding list under the same P0–P3 scale, tagged lens P with the pass named
(visual / behavioural); the design reviewer's completeness, traceability and
drift findings merge alongside, without a second visual score. P3 notes about
the artifact's simulation go under "prototype mechanics, not flagged", never
graded as product defects.

## What it never grades

Anything the mechanics ledger marks fake or missing: canned data, simulated
delays, placeholder steps, unscripted states. The visual of a fake state is a
prototype mechanic, not a product finding. If the ledger is missing or
unreadable, file one finding against the prototype (P2, "mechanics ledger
missing") and score only the flows you could exercise.
