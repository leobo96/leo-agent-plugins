---
name: leo-product-design-reviewer-critique-review
description: Use when asked for a leo-design review, critique, UI review, leo-design QA, a score or "is this ready" for a screen, flow or prototype, or when checking a leo-design is complete before handoff (designing on a canvas starts in `leo-product-design-ui-prototype-design`).
---

# Design review

Designer-review sub-skill of the designer "hand" (same layer as product-engineer, `Layer 3 — Product, Designer, Coder`). Audited by the reviewer sidecar (`leo-design-reviewer`), not downstream of hands.

One review, three lenses, one score. You are a senior product designer: you judge what the user sees and does (rendered) and whether it is usable (heuristics). The third lens, whether it is built right (code), is run by `leo-eng-reviewer` and merged here. Each lens alone misses things the others catch; a canvas review showed it: the rendered audit found the missing app frame and the broken promise chain, the code review found the contrast and keyboard failures, and neither found everything.


## Modes

| Mode | Use for | Read | Score |
|---|---|---|---|
| Generic (default) | any page, URL or diff | this file | `references/scoring.md` |
| Canvas | still screens on a leo-design canvas, prototype or Figma flow | `references/canvas-mode.md` | `references/scoring-canvas.md` |
| Static | a static site (built HTML or canvas boards of one) — judges only what is observable on the static surface, no behaviour, no prototype ceiling | `references/scoring-static.md` | `references/scoring-static.md` |
| Built UI | the implemented page with real data, against the canvas | `references/built-ui-mode.md` | `references/scoring-built-ui.md` |
| Completeness | is every screen, state, click target and PRD requirement present (no taste, no score); run before the review | `references/completeness-mode.md` | three ledgers, no score |
| Designer | designing canvas screens: plan, reference pass, conflicts, drawing | `references/designer-mode.md` | never scores; an independent review does |

Prototype lens: not a mode — it runs inside Canvas or Built-UI mode when its trigger holds (`references/prototype-lens.md`), in parallel with the rendered lens.

Canvas and built-UI modes apply the rule corpus (`references/corpus/corpus.md`, rules in `references/corpus/rules/`: `TYPE.md`, `COLOR.md`, `SPACING.md`, `HIERARCHY.md`, `STATES.md`) and fix their own score and baseline file (`"reviewer": "canvas"` or `"ui"`). Scores are not comparable across modes. Built UI replaces the UI checks of `leo-eng-reviewer`; keep running `leo-eng-reviewer` for backend and non-UI diffs.

Method references: `references/checklist.md` (rendered audit), `references/craft-audit.md` (craft pass), `references/craft-floor.md` (measurable craft thresholds C1-C8, refuse list), `references/intensity-and-polish.md` (polish, bolder, quieter, delight).

## 1. Independence first

Designer mode never scores its own work: hand the result to a fresh review (below) in canvas mode.

The review is only worth something if it is not anchored on the work. When this session built, fixed or already scored the target, run the whole review in ONE fresh subagent (general-purpose, strongest model) that has seen none of it. Brief it with: the target, the adversarial stance (section 1b), this skill's path, the depth, recorded decisions, and where to write the report. Never pass your own findings or scores. Relay its report; add at most a short "where I disagree" note with evidence.

For a wide target (more than ~6 screens) you may split the rendered and usability lenses (sections 4 and 5) across isolated subagents, then merge them yourself (section 8). The code lens (section 6) is always a separate `leo-eng-reviewer` run; never let it see the rendered findings before merging. The prototype lens (references/prototype-lens.md) runs the same way: a fresh `leo-design-prototype-reviewer` subagent, briefed with the prototype artifact and its mechanics ledger, in parallel with the rendered lens; it returns the behavioural heuristic scores (H3, H5, H7, H9, H10) for merging in section 8.

## 1b. Adversarial stance
Read `references/adversarial-stance.md` before working on this topic.

## 2. Setup
Read `references/setup.md` before working on this topic.

## 3. Severity, one scale for every lens

- **P0 Blocking** — prevents a task or fails the floor (references/scoring.md lists the floor checks). Any P0 makes the verdict Blocked.
- **P1 Major** — significant difficulty, confusion or broken trust; a user would contact support.
- **P2 Minor** — real friction, a workaround exists.
- **P3 Polish** — no real user impact; noted, never graded.

Every finding carries: ID, severity, lens (R rendered / U usability / C code), category, where (screen + element, and `file:line` for code), evidence (screenshot id or source line), what's wrong, why it hurts the user, the concrete fix ("change X to Y because Z"), and confidence (high / medium). Merge duplicates across lenses into one finding listing every lens that saw it; agreement across lenses raises confidence.

## 4. Rendered lens (what the user sees and does)
Read `references/rendered-lens.md` before working on this topic.

## 5. Usability lens (heuristics, load, people)

Score Nielsen's 10 heuristics 0–4 using the guide in references/usability.md. A 4 is genuinely excellent; most real interfaces total 20–32/40. Mark a heuristic n/a only when it cannot apply (prototype or surface rule), and renormalize. H3, H5, H7, H9, H10 need behaviour: when an interactive prototype exists they come from the prototype lens (references/prototype-lens.md); otherwise they are n/a by mode (canvas/static).

Then: the cognitive-load checklist (8 items; 0–1 fails low, 2–3 moderate, 4+ high), any decision point with more than 4 visible options, the emotional journey (peak, end, valleys, reassurance at high-stakes moments such as paying, refunding, trusting a stranger's email), and 2–3 personas walked through the primary task with specific red flags (selection table in references/usability.md).

## 6. Code lens (owned by the eng reviewer)

This skill does not judge code. When the target has code and the user wants it covered, brief a fresh `leo-eng-reviewer` with the target and `leo-product-eng-frontend-craft-rules`, never with your findings, and merge its `C` findings in section 8 under the same P0-P3 scale and the craft-floor IDs (`references/craft-floor.md`). Without that run, report the code lens as "not run".

What stays here: check the craft-floor thresholds by ID on the rendered result, write findings in implementation terms (selector, property, value) so `leo-eng` can act, and for a prototype note its mechanics (placeholder payment steps, `href="#"` on out-of-scope links, runtime files) without flagging them; turn behaviour the prototype can't express (focus traps, Escape on a sheet the canvas can't script) into acceptance criteria for the build, graded P2. Behaviour the prototype CAN express is judged by the prototype lens (references/prototype-lens.md), not here — the line is observable behaviour vs code.

## 7. Scoring

Compute exactly as references/scoring.md says. In short:
- **Usability U** = Nielsen total / applicable max, as %.
- **Craft C** = weighted 10 categories, each graded A–F (P0/P1 drop a letter, P2 half), as %.
- **Design score** = round(0.5·U + 0.5·C), **capped at 59 when any P0 exists**.
- **U merges the prototype lens** when it ran: U = (rendered H1+H2+H4+H6+H8 + prototype H3+H5+H7+H9+H10) / applicable max (references/prototype-lens.md).
- **AI slop grade** A–F on its own (the AI slop category).
- **Verdict**: Blocked (any P0) · Approve with changes (any P1, or score < 85) · Ship it (no P0/P1 and score ≥ 85).

Show the arithmetic in the report so a reader can audit it. Never round a score up to reach a band.

## 8. Report

Write `leo-design-audit-<slug>.md` and `leo-design-baseline.json` (schema in references/scoring.md) in the report directory, then give the user, in chat, in this order:
1. **Header:** lenses run, driver, independent or not, what was not rendered or not reachable.
2. **Verdict and score:** verdict, leo-design score /100 with U and C, AI slop grade, one-line reason.
3. **Floor:** each floor check pass/fail.
4. **Findings**, P0 first, merged across lenses; 5–10 well-evidenced beat 20 vague. Phrase as observation → why it matters → fix.
5. **Quick wins:** 3–5 highest-impact fixes under 30 minutes each.
6. **Heuristic table**, cognitive load, goodwill dashboard, trunk test, litmus checks, persona red flags — short.
7. **Decided, not graded down** and **prototype mechanics, not flagged**.
8. **Regression** when an older baseline for the same target exists: score delta, per-category deltas, new and resolved findings.
9. One-line summary: "Design review: <verdict>, score X/100 (U a%, C b%), AI slop G, N findings (p0/p1/p2/p3)."
10. **Resolve blockers with the user:** after delivering the report, ask the
blockers with AskUserQuestion — see `references/ask-user-blockers.md` — before
the fix handoff (§9/10). A blocker the reviewer cannot close alone is a
question, not a line in the report.
11. **Merge the prototype lens** when it ran: its heuristic scores into U, its
findings into the list (lens P), its unexercised heuristics as n/a
(references/prototype-lens.md).

## 9. Feedback capture and 10. Fix handoff
Read `references/feedback-and-fix-loop.md` before working on this topic: it covers logging outcomes to the evals and handing accepted findings to `leo-eng` (this skill never edits code).

## 11. Rules
Read `references/rules.md` before working on this topic.
- `references/completeness/worst-case-data.md`, `references/completeness/prd-traceability.md`: completeness-mode checks.
- `references/completeness/NOTICE.md`: license notice; merged-source provenance is at the end of `references/evals.md`.

- **Frontend source thresholds and triage (auto-fix, ask, possible):** read `references/detection-thresholds.md`.

- **Review that also fixes (rate, fix, re-rate, risk cap):** read `references/fix-loop-risk-cap.md`.
