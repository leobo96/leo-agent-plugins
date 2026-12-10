# Canvas scoring (draft weights)

For a static site, use `references/scoring-static.md` instead: it judges only
what is observable on the static surface, scores Content and AI slop (fully
observable on static copy and layout), and has no prototype ceiling — 100/100
is attainable there. The rules below are for canvas prototypes with behaviour
still to be built.

U: Nielsen 10 heuristics, 0-4 each, n/a allowed for what a still canvas cannot show; U = total / applicable max, as %.

C: weighted categories graded A-F as %. Start each category at A (100). Each P1 costs 15 points, each P2 7.5, floor at 0, except that Completeness never loses more than 40 points to STATES-001, STATES-002 and STATES-003 findings together. A 90+, B 80-89, C 70-79, D 60-69, F below 60. Show the points, not only the letter. A P0 is handled by the cap and costs no category points. Letters:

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

Mapping: STATES rules feed Completeness; TYPE rules feed Typography (TYPE-002 feeds Hierarchy, TYPE-004 also Phone boards on 390 boards); HIER feeds Hierarchy; SPACE feeds Spacing (SPACE-005 Phone boards); COLOR feeds Color. A P1 on a heuristic's subject caps that Nielsen heuristic at 2. A finding that rests only on a usability heuristic moves U and never C.

Consistency is fed by unrecorded deviations from DESIGN.md (a value, component or pattern that DESIGN.md defines and the board departs from, with no resolved-conflict decision): P1 or P2 by the rule's own severity logic, 15 or 7.5 points each. Content and AI slop have no rule yet and are n/a; the report says so and lists the findings that would have fed them as P3 notes. Report Completeness twice: points before the 40-point cap and after it, so canvases stay comparable when the cap binds.

A category that no in-scope rule feeds is n/a and is left out of C (C is renormalized over the scored weights), never counted as 100.

Score = round(0.5 U + 0.5 C); cap 59 with any P0. Verdict: Blocked (P0), Approve with changes (P1 or score under 85), Ship it. Show the arithmetic. Weights are a draft to calibrate against the screens-page baselines (84, 59, 81, 80, 80).

Blockers to 100/100 listed in the report are not left as notes: route them to
the user with AskUserQuestion (`references/ask-user-blockers.md`). Structural
ones — U capped by stills, Content and AI slop n/a, dark decided-not-drawn —
are decided as "accept the ceiling" or "move to built-UI mode"; they are never
re-graded in canvas mode.
