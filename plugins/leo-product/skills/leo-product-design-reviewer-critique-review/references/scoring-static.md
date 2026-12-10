# Static-site scoring

For a static site: the shipped page is static HTML/CSS (or canvas boards of
one), with no flows, no forms, no dynamic behaviour to exercise. The review
judges only what is observable on the static surface; anything that needs
behaviour is out of scope, not a deduction.

## Lenses

Rendered + usability only. Code lens not run: there is no behaviour to judge;
static markup structure (headings, landmarks, alt text) is checked inside the
rendered lens.

## Usability U

Nielsen's 10 heuristics, 0–4 each. n/a when the heuristic needs behaviour the
static site does not have: H3 (control/freedom), H5 (error prevention), H7
(flexibility/efficiency), H9 (error recovery), H10 (help/documentation) are
n/a on a static page with no flows, inputs or errors. U = total / applicable
max, as %.

A 4 is attainable on every applicable heuristic from static evidence alone.
Decided-not-drawn dynamic outcomes (a dark-theme result behind a toggle,
JS-driven state changes) are out of scope and must not cap a heuristic:
judge H1 on the states the static site actually has (active nav item, toggle
state, focus, current section). A heuristic capped by a finding on its own
subject stays capped (a P1 on consistency caps H4 at 2, as in canvas scoring).

## Craft C

Same 9 categories and weights as canvas scoring (scoring-canvas.md), except
Content and AI slop are SCORED, not n/a: on a static site the copy is fully
observable (a factual error feeds Content) and the layout patterns are fully
observable (a template tell feeds AI slop). Renormalized weight is 100 when
all categories apply; Phone boards is scored only when a 390 board exists.

A P0 is handled by the cap (59) and costs no category points, as in canvas
scoring. Show the arithmetic; never round up to reach a band.

## Ceiling

There is no prototype ceiling in static mode: the static surface IS the
product, so 100/100 is attainable — U 20/20 and C 100, zero P1/P2 findings,
every applicable heuristic at 4. The built-UI mode still exists for dynamic
behaviour (the toggle outcome, JS states); a static 100 does not certify it.
