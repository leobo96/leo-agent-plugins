# Mode scoring: canvas, static, built UI

All three: design score = round(0.5 U + 0.5 V), capped at 59 with any P0;
show the arithmetic; scores are not comparable across modes. U is Nielsen
usability from the Operate lens; V is the shared visual base (the
`visual-review` dependency) at the declared mode's weights. The mode
changes the evidence and what is n/a, never the visual motor. The generic
mode uses `scoring.md`.

## Canvas

Evidence is still boards. V: base dimensions in Operate mode, fed by the
corpus board checks (`corpus/`): TYPE feeds typography (TYPE-002 hierarchy,
TYPE-004 density on 390 boards), HIER hierarchy, SPACE composition
(SPACE-005 density), COLOR colour and brand, STATES affordance and the
completeness findings. Consistency findings are unrecorded deviations from
DESIGN.md. Content and slop are judged only where boards show real copy and
layout; otherwise they are reported as not judged, never scored as perfect.

U: heuristics a still cannot show (H3, H5, H7, H9, H10 without flows) are
n/a and renormalize; a finding on a heuristic's subject caps it. Completeness
is reported as ledgers with severity, including the STATES cap: missing-state
findings together never read as more than their worst severity plus one
grade of verdict pressure — report completeness before and after that cap.

Ceiling: a canvas rarely exceeds ~90 because behaviour is unexercised; say
so. Structural blockers to 100 are routed to the user with ask-user
(`ask-user-blockers.md`): accept the ceiling or move to prototype/built mode.

## Static site

The shipped page is static HTML/CSS (or canvas boards of one) with no flows,
forms or dynamic behaviour. Judge only what the static surface shows;
anything needing behaviour is out of scope, not a deduction. V uses the
surface's own mode (Persuade or Read for most static sites) at that mode's
weights; U marks H3, H5, H7, H9, H10 n/a without flows. Decided-not-drawn
dynamic outcomes never cap a heuristic. No ceiling: the static surface is
the product, so 100 is attainable; it does not certify dynamic behaviour.

## Built UI

Evidence is the implemented page with real data at real widths (1440, 390).
U: all ten heuristics scored. V: base in Operate mode on the rendered
result; fidelity to canvas, accessibility floor checks, states, real-data
behaviour, motion and performance file findings into the dimension or
heuristic they hurt and cap through severity — no separate category score.
When a prototype lens ran earlier, built-UI V replaces prototype V as
superior evidence; never average them.

Verdict in every mode: Blocked (any P0), Approve with changes (any P1 or
score under 85), Ship it (no P0/P1 and at least 85).
