# Mode scoring: canvas, static, built UI

All three: Score = round(0.5 U + 0.5 C), capped at 59 with any P0; show the arithmetic; scores are not comparable across modes. The generic mode uses `scoring.md`.

## Canvas (draft weights)

U: Nielsen 10 heuristics, 0-4 each, n/a allowed for what a still canvas cannot show; U = total / applicable max, as %.

C: weighted categories graded A-F as %. Start each category at A (100). Each P1 costs 15 points, each P2 7.5, floor at 0, except that Completeness never loses more than 40 points to STATES-001, STATES-002 and STATES-003 findings together. A 90+, B 80-89, C 70-79, D 60-69, F below 60. Show the points, not only the letter. A P0 is handled by the cap and costs no category points.

| Category | Weight |
|---|---|
| Hierarchy | 15 |
| Completeness and flow | 15 |
| Consistency | 14 |
| Typography | 12 |
| Spacing | 12 |
| Content | 12 |
| Color | 10 |
| AI slop | 5 |
| Phone boards | 5 |

Mapping: STATES rules feed Completeness; TYPE rules feed Typography (TYPE-002 feeds Hierarchy, TYPE-004 also Phone boards on 390 boards); HIER feeds Hierarchy; SPACE feeds Spacing (SPACE-005 Phone boards); COLOR feeds Color. A P1 on a heuristic's subject caps that heuristic at 2. A finding that rests only on a usability heuristic moves U and never C.

Consistency is fed by unrecorded deviations from DESIGN.md (a value, component or pattern DESIGN.md defines and the board departs from, with no resolved-conflict decision): P1 or P2 by the rule's own severity logic, 15 or 7.5 points each. Content and AI slop have no rule yet and are n/a on canvas: the report says so and lists the findings that would have fed them as P3 notes. Report Completeness twice, before and after the 40-point cap. A category no in-scope rule feeds is n/a and left out of C (C is renormalized over the scored weights), never counted as 100.

Verdict: Blocked (P0), Approve with changes (P1 or score under 85), Ship it. Weights are a draft to calibrate against the screens-page baselines (84, 59, 81, 80, 80).

Blockers to 100/100 are routed to the user with ask-user (`references/ask-user-blockers.md`), not left as notes. Structural ones (U capped by stills, Content and AI slop n/a, dark decided-not-drawn) are decided as "accept the ceiling" or "move to built-UI mode" and never re-graded in canvas mode.

## Static site

The shipped page is static HTML/CSS (or canvas boards of one) with no flows, forms or dynamic behaviour. The review judges only what the static surface shows; anything needing behaviour is out of scope, not a deduction. Lenses: rendered and usability only (static markup structure, such as headings, landmarks and alt text, is checked inside the rendered lens); the code lens is not run.

- **U:** Nielsen 10, 0-4 each. n/a when the heuristic needs behaviour: H3, H5, H7, H9 and H10 are n/a on a page with no flows, inputs or errors. U = total / applicable max, as %. A 4 is attainable on every applicable heuristic from static evidence. Decided-not-drawn dynamic outcomes (a dark theme behind a toggle, JS state changes) are out of scope and never cap a heuristic: judge H1 on the states the page has (active nav item, toggle state, focus, current section). A finding on a heuristic's own subject still caps it (a P1 on consistency caps H4 at 2).
- **C:** the same 9 categories and weights as canvas, except Content and AI slop are SCORED: the copy is fully observable (a factual error feeds Content) and the layout patterns are (a template tell feeds AI slop). Phone boards is scored only when a 390 board exists. A P0 costs no category points. Never round up to reach a band.
- **Ceiling:** none. The static surface is the product, so 100/100 is attainable (U 20/20, C 100, no P1/P2, every applicable heuristic at 4). Built-UI mode still covers dynamic behaviour; a static 100 does not certify it.

## Built UI (draft weights)

U: Nielsen 10 heuristics, 0-4 each, none n/a (the real UI shows all of them); U = total / 40, as %.

C: weighted categories graded A-F, as %:

| Category | Weight |
|---|---|
| Design-rule conformance | 20 |
| Fidelity to the canvas | 15 |
| Accessibility | 15 |
| States | 12 |
| Real widths (1440, 390) | 12 |
| Real data | 10 |
| Motion | 8 |
| Performance | 8 |

Verdict as in canvas mode. Weights are a draft; calibrate on the first pilot pages.
