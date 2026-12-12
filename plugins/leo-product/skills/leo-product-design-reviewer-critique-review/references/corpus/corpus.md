# Design corpus

Canvas evidence checks that designer mode and both review modes (canvas, built UI) read. The generic visual principles behind TYPE, COLOR, HIERARCHY and SPACING live in the shared visual base (the `visual-review` dependency); these files keep only the board-level checks — 390 boards, group counts, target screens, tabular figures — that feed the base dimensions. STATES is Operate completeness and stays whole. One visual motor, board-level evidence.

## Layout
- `rules/<TOPIC>.md`: one file per topic (TYPE, STATES, ...), 4-6 KB each. One rule per ID.
- `judgment/<topic>.md` (created when the first such advice exists): advice with no Check. Never scored.
- The project's own leo-design system (`DESIGN.md`, rules only, with history in a separate log) is read in full by every leo-design task. Corpus rules cite its IDs in `Source`; they never replace the read.

## Rule format
```
ID: TYPE-003
Rule: one imperative sentence.
Why: one clause.
Check: lens R|C|U, the evidence that proves or breaks it on a still screen.
Severity: P0|P1|P2|P3 (P3 is noted, never graded).
Fix: change X to Y.
Source: DESIGN.md ID or skill.
```
IDs are stable and reuse the project's prefixes. A rule line carries a status, `decided` or `shipped`; a `decided` value is a rule the designer follows and the reviewers accept, even if the code does not do it yet. A rule with no Check is advice and goes to `judgment/`.

## Scope: leo-design phase only
If a still image can prove or break the rule, it is a leo-design rule. Motion, keyboard, focus, ARIA, screen-reader names, real touch, performance and real loading and errors belong to the frontend skills (`leo-product-eng-react-component-rules`, `leo-product-eng-frontend-api-layer`, `leo-product-design-ui-copy-rules`, the test strategy). A leo-design hands those off as pointers to the owning skill.

## Precedence (working order, first wins)
1. Resolved-conflict decisions (recorded in the plan).
2. The project's DESIGN.md rules.
3. Other recorded decisions (vote pages, canvas notes, PRD rules).
4. The user's words.
5. the optional leo-design-patterns skill when installed, then these rules.

The ideal order (codebase, static checks, rules and docs, human prompt) is documented but not in force until every layer has been evaluated.

## Conflicts
- Found in the plan phase only. The plan lists each: request, rule ID, what each side implies.
- Resolved with ask-user. Options, recommended first: follow DESIGN.md; build the request and open a decision; amend DESIGN.md.
- The answer is recorded as a resolved-conflict decision and outranks DESIGN.md for that case.
- After a deviation or amendment, the plan proposes the DESIGN.md update (abstracted pattern, proposed rule ID, scope, check). Once merged, the decision retires into DESIGN.md.
- Reviewers never find conflicts. Two rules that seem to clash are a corpus defect: report `corpus-conflict` (rule IDs, subject), score neither for that element, never deduct leo-design points.

## Corpus lint
Run by hand before each release of the corpus (no script yet): every rule block has Rule, Why, Check, Severity, Fix, Source; every Check names a lens; no severity P0 outside what the floor owns; overlapping rules name which one scores.
No two active rules give opposite verdicts on the same subject and scope; no value stated in two places; every rule line has a Check or is in `judgment/`.

## Status
Pilot: `rules/TYPE` and `rules/STATES` have been run through six independent reviews (spread of raw scores 6 points). `rules/HIERARCHY`, `SPACING` and `COLOR` are first drafts, untested. All are drafts distilled from the leo-design skills and need a run of both review modes before more topics are added.
