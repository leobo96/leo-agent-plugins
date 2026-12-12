---
name: leo-product-design-reviewer-critique-review
description: Use when asked for a leo-design review, critique, UI review, QA, a score or "is this ready" for a screen, flow or prototype, or to check a leo-design is complete before handoff (designing starts in `leo-product-design-ui-prototype-design`).
---

# Design review

Product review is the shared visual review potentiated by an Operate lens, as prototype review potentiates canvas review. The visual base (detector, seven dimensions, gates, facts-only lint, mode before scoring) comes from the `visual-review` dependency in Operate mode, never re-derived here. This skill adds Nielsen usability, task completion, states, completeness, PRD traceability and canvas↔prototype drift. The code lens is run by `leo-eng-reviewer` and merged here. One review, one score, no second visual motor.

## Modes

| Mode | Use for | Read | Score |
|---|---|---|---|
| Generic (default) | any page, URL or diff | this file | `references/scoring.md` |
| Canvas | still screens on a leo-design canvas, prototype or Figma flow | `references/canvas-mode.md` | `references/scoring-modes.md` (Canvas) |
| Static | a static site (built HTML or canvas boards of one) — judges only what is observable on the static surface, no behaviour, no prototype ceiling | `references/scoring-modes.md` (Static) | `references/scoring-modes.md` (Static) |
| Built UI | the implemented page with real data, against the canvas | `references/built-ui-mode.md` | `references/scoring-modes.md` (Built UI) |
| Completeness | is every screen, state, click target and PRD requirement present (no taste, no score); run before the review | `references/completeness-mode.md` | three ledgers, no score |
| Designer | designing canvas screens: plan, reference pass, conflicts, drawing | `references/designer-mode.md` | never scores; an independent review does |

Prototype lens: not a mode — it runs inside Canvas or Built-UI mode when its trigger holds (`references/prototype-lens.md`) and then owns U and V: the visual base exercised through the real states plus behavioural heuristics; the design reviewer keeps completeness, traceability and drift.

Canvas and built-UI modes add corpus board checks (`references/corpus/corpus.md`) feeding the base dimensions, never a separate visual score. Scores are not comparable across modes. Method: `references/checklist.md` (probe, trunk test, goodwill), `references/craft-floor.md` (Operate thresholds C6-C8), `references/intensity-and-polish.md` (steering vocabulary).

## 1. Independence first

Designer mode hands its result to a fresh canvas-mode review.

When this session built, fixed or already scored the target, run the whole review in ONE fresh subagent that has seen none of it: brief target, adversarial stance (§1b), this skill's path, depth, recorded decisions, report path; never your findings or scores. Relay its report with at most a short evidenced disagreement.

Wide targets (>~6 screens) may split visual base and Operate lens (§4–5) across isolated subagents, merged in §8; the visual subagent returns dimension scores, never a product verdict. Code lens (§6) is always a separate `leo-eng-reviewer` run, blind to visual findings until merge. Prototype lens likewise: fresh `leo-design-prototype-reviewer`, artifact and mechanics ledger only; U and V come from its scores alone (§8).

## 1b. Adversarial stance
Read `references/adversarial-stance.md` before working on this topic.

## 2. Setup
Read `references/setup.md` before working on this topic.

## 3. Severity, one scale for every lens

- **P0 Blocking** — prevents a task or fails the floor (references/scoring.md lists the floor checks). Any P0 makes the verdict Blocked.
- **P1 Major** — significant difficulty, confusion or broken trust; a user would contact support.
- **P2 Minor** — real friction, a workaround exists.
- **P3 Polish** — no real user impact; noted, never graded.

Every finding carries: ID, severity, lens (V visual base / U usability / C code / P prototype), category or rule id, where (screen + element, and `file:line` for code), evidence (screenshot id or source line), what's wrong, why it hurts the user, the concrete fix ("change X to Y because Z"), and confidence (high / medium). Merge duplicates across lenses into one finding listing every lens that saw it; agreement across lenses raises confidence.

## 4. Visual base in Operate mode (what the user sees)
Apply the `visual-review` dependency, mode Operate declared per screen before scoring: cold pass, lint, gates, detector, seven dimensions at Operate weights. Its score is V; findings merge under lens V. Then gather Operate evidence per `references/rendered-lens.md` (probe, trunk test, goodwill, consistency, corpus checks). Persuade screens inside a product surface use the base in Persuade mode.

## 5. Usability lens (heuristics, load, people)

Score Nielsen's 10 heuristics 0–4 (`references/usability.md`); n/a only when inapplicable, renormalized. With a prototype, all ten come from the prototype lens; without one, H3/H5/H7/H9/H10 are n/a by mode (canvas/static). Then cognitive-load checklist, decision points with >4 options, emotional journey, and 2–3 personas on the primary task with red flags.

## 6. Code lens (owned by the eng reviewer)

This skill does not judge code. Brief a fresh `leo-eng-reviewer` (target plus `leo-product-eng-frontend-craft-rules`, never your findings) and merge its `C` findings in §8; without that run, report code lens "not run". Here: craft-floor IDs on the rendered result, findings in implementation terms, prototype mechanics noted not flagged, behaviour the prototype can't express becomes P2 acceptance criteria. Observable behaviour is the prototype lens's; code is the eng reviewer's.

## 7. Scoring

Compute exactly as references/scoring.md says: usability U from the Operate lens, visual V from the base dimensions at Operate weights, design score = round(0.5·U + 0.5·V) capped at 59 on any P0, the AI slop grade from the base detector clusters, and the verdict (Blocked, Approve with changes, Ship it). Completeness findings cap and block through severity, never through a second visual score. When the prototype lens ran, U and V both come from the prototype reviewer — V exercised through the real states (references/prototype-lens.md).

Show the arithmetic so a reader can audit it; never round up to reach a band.

## 8. Report

Write `leo-design-audit-<slug>.md` and `leo-design-baseline.json` (schema in references/scoring.md) in the report directory, then tell the user in chat, in this order:
1. **Header:** lenses run, driver, independent or not, what was not rendered or not reachable.
2. **Verdict and score:** verdict, leo-design score /100 with U and V, AI slop grade, one-line reason.
3. **Floor:** each floor check pass/fail.
4. **Findings**, P0 first, merged across lenses; 5–10 well-evidenced beat 20 vague; observation → why → fix.
5. **Quick wins:** 3–5 top fixes under 30 minutes each.
6. **Heuristic table**, cognitive load, goodwill dashboard, trunk test, litmus checks, persona red flags — short.
7. **Decided, not graded down** and **prototype mechanics, not flagged**.
8. **Regression** when an older baseline for the same target exists: score delta, per-category deltas, new and resolved findings.
9. One-line summary: "Design review: <verdict>, score X/100 (U a%, V b%), AI slop G, N findings (p0/p1/p2/p3)."
10. **Resolve blockers with the user:** after the report, ask the blockers with ask-user (`references/ask-user-blockers.md`) before the fix handoff (§9/10); a blocker the reviewer cannot close alone is a question, not a report line.
11. **Merge the prototype lens** when it ran: U and V from the prototype reviewer alone (visual base exercised through the states, anti-halo order), findings into the list (lens P, passes separate), your completeness/traceability/drift findings merged with no second visual score, unexercised as n/a (references/prototype-lens.md).

## 9. Feedback capture and 10. Fix handoff
Read `references/feedback-and-fix-loop.md` before working on this topic: it covers logging outcomes to the evals and handing accepted findings to `leo-eng` (this skill never edits code).

## 11. Rules
Read `references/rules.md` before working on this topic.
- `references/completeness/worst-case-data.md`, `references/completeness/prd-traceability.md`: completeness-mode checks.
- `references/completeness/NOTICE.md`: license notice; provenance is at the end of `references/evals.md`.

- **Frontend source thresholds and triage (auto-fix, ask, possible):** read `references/detection-thresholds.md`.

- **Review that also fixes (rate, fix, re-rate, risk cap):** read `references/fix-loop-risk-cap.md`.
