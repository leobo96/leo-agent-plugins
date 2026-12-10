# Prototype lens (behavioural heuristics on the interactive prototype)

The behavioural heuristics need behaviour. When the target has real flows and
an interactive prototype artifact exists, the prototype lens scores them;
when it does not, they stay n/a and nothing is lost (canvas and static modes
already handle that).

## Trigger

Run the prototype lens only when BOTH hold:

- the target has at least one real flow (a form, a multi-step flow, a
  destructive action, an error path, a shortcut or help surface);
- an interactive prototype artifact exists, built by
  `leo-design-prototype-builder`, with a mechanics ledger the reviewer can
  read.

Static sites, still canvases and targets without flows do not trigger it:
their heuristics are n/a by mode (scoring-canvas.md, scoring-static.md), and
running the lens would add cost for nothing to judge.

## Who runs it

A fresh `leo-design-prototype-reviewer` subagent, briefed with: the
prototype artifact, its mechanics ledger, the flow list, this skill's path,
and references/usability.md. Never pass it your own findings or scores. It
returns heuristic scores (H3, H5, H7, H9, H10, 0–4 each) and findings in the
standard shape. Run it in parallel with the rendered lens (SKILL.md §1);
merge in §8.

## What it owns, and the line with the code lens

- Prototype lens: observable behaviour — the five heuristics, keyboard and
  focus as experienced, interaction states, error flows end to end.
- Rendered lens (design reviewer): H1, H2, H4, H6, H8 and everything visible
  on the surface. The prototype reviewer never re-scores these.
- Code lens (eng reviewer): markup, ARIA, structure, performance. If a
  behaviour is broken in the prototype AND in the code, file it once, under
  the lens that saw it first, and cross-reference the other — never two
  findings for one defect.

## Merge rule (SKILL.md §8)

U = (design reviewer's H1+H2+H4+H6+H8 + prototype lens's H3+H5+H7+H9+H10)
/ applicable max, as %. A heuristic the prototype lens did not exercise is
n/a (not a 3); a heuristic capped by a finding on its subject stays capped.
The prototype lens's findings merge into the finding list under the same
P0–P3 scale, tagged lens P. Its P3 notes about the artifact's simulation go
under "prototype mechanics, not flagged", never graded as product defects.

## What it never grades

Anything the mechanics ledger marks fake or missing: canned data, simulated
delays, placeholder steps, unscripted states. If the ledger is missing or
unreadable, file one finding against the prototype (P2, "mechanics ledger
missing") and score only the flows you could exercise.
