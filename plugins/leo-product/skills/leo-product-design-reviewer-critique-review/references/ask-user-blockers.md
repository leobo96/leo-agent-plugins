# Resolve blockers with the user (AskUserQuestion)

A blocker the reviewer cannot close alone is a question for the user, not a
line in the report. Applies after the report is written and delivered, before
the fix handoff (feedback-and-fix-loop.md §10).

## When to ask

Ask when the report contains any of these:

- a P0 or P1 finding whose fix is a product decision, not a mechanical change;
- a finding deferred because it needs a product decision, copy from the team,
  or contradicts a recorded decision;
- a structural blocker in the report's "what blocks 100/100" section
  (canvas mode: U capped by stills, Content / AI slop n/a, dark
  decided-not-drawn, an outlier the score cannot grade);
- a risk-cap stop (fix-loop-risk-cap.md: above 20%).

Do not ask what the skill can decide itself: mechanical fixes (contrast
values, token corrections, scale mismatches, missing states the spec already
defines), anything verifiable against the spec or the source. One round of
questions per review, unless an answer creates a new blocker.

## How to ask (AskUserQuestion)

- One question per blocker, at most 4 questions per call. P0 first, then
  score-moving decisions, then design decisions.
- Each question has 2–4 options. Every option carries a label and a
  description stating the consequence: what changes on the page, and the score
  impact, if any.
- Always include the honest option: keep the recorded decision, or defer —
  when that is a real alternative. Never offer a fake "do nothing" that hides
  the cost.
- Say plainly when an answer cannot move the score. Structural blockers
  decide what gets built, not the number: U cannot rise on stills, Content
  and AI slop are n/a in canvas scoring, and no answer to a P3 changes C.
  The question is still worth asking, because it decides the build.
- Ask in the user's language when the session is in another language; the
  report stays in the skill's language.

## After the answers

- An accepted answer becomes a recorded decision ("Deciso, non declassato"):
  write it into the spec and the report's decided section, then hand it to
  the fix loop as an approved fix. The next review judges the new decision,
  it does not re-grade the old one.
- A rejected or deferred answer goes to feedback.jsonl with outcome
  `rejected` or `deferred` and the reason (feedback-and-fix-loop.md §9).
- If the user picks the ceiling ("accept the score, move on"), stop the fix
  loop and hand off to the next mode (canvas → built UI) instead of iterating.
