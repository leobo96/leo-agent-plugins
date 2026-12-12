# Scoring system

One number out of 100: usability U from the Operate lens and visual V from the shared visual base, gated by a floor. No second visual motor. Show every step of the arithmetic in the report.

## 1. The floor (gate)

These are not opinions; each failure is a **P0** and the verdict is **Blocked** no matter how good the rest is. Check each one and report pass/fail.

| # | Floor check | Fails when |
|---|---|---|
| F1 | Task completion | A primary flow can't be finished (dead button, dead end, wrong destination) |
| F2 | Touch targets (library-covered: only custom or overridden controls) | An interactive control is under 44×44 px on touch with no hit-area extension (inline text links inside a sentence are exempt) |
| F3 | Text contrast (library-covered: only colors set outside tokens) | Body or label text under 4.5:1 (3:1 for ≥24 px or ≥18.66 px bold), placeholder included |
| F4 | Keyboard | A control is unreachable by Tab, has no visible focus, or an overlay can't be closed by keyboard |
| F5 | Names | An icon-only control or a form field has no accessible name / visible label |
| F6 | Motion safety (library-covered: only custom animation) | Something moves with no `prefers-reduced-motion` path |
| F7 | Destructive safety | An irreversible action has no confirmation and no undo |

Prototype rule: a floor check that the prototype technology cannot express (a focus trap in a canvas that can't script one) is not a P0; it becomes a P2 acceptance criterion for the build and the check is reported as "n/a in prototype".

## 2. Usability U (from impeccable critique)

Nielsen's 10 heuristics, each 0–4 (guide in usability). U = total / applicable max × 100.
- n/a only when the heuristic genuinely cannot apply: 7 (flexibility) and 10 (help) on Persuade/Experience surfaces; any heuristic the prototype can't exercise. Renormalize: 8 scored heuristics → max 32.
- A finding lowers the heuristic it violates: a P0 or P1 caps that heuristic at 2, a P2 at 3.
- Anchors: 4 = genuinely excellent, nothing to add; 3 = good, minor gaps; 2 = partial, real gaps; 1 = mostly failing; 0 = absent. Most real interfaces land at 50–80%.

## 3. Visual V (from the shared visual base)

V is the seven-dimension score of the `visual-review` dependency, applied
in Operate mode (affordance 25, density 20, hierarchy 15, composition 15,
typography 10, colour 10, brand 5), with its detector taxonomy, tiered
gates, facts-only lint and finding caps (P0/P1 cap a dimension at 2, P2
at 3). This skill does not re-derive visual rules: corpus board checks,
checklist evidence and craft-floor thresholds feed findings into the base
dimensions; they never form a second visual score. The AI slop grade is
the base detector-cluster grade (A–F), reported on its own.

Operate-only checks that are not visual dimensions — interaction-state
completeness, responsive behaviour at real widths, motion, performance as
design, microcopy — file findings under the dimension or heuristic they
hurt (affordance, density, H1/H5/H9) and cap through severity. Completeness
and PRD traceability likewise cap and block through severity, with no
score of their own.

## 4. Design score and verdict

**Design score = round(0.5 × U + 0.5 × V)**, then **min(score, 59) if any P0**.

| Score | Band |
|---|---|
| 90–100 | Excellent |
| 75–89 | Good |
| 60–74 | Needs work |
| 0–59 | Poor / Blocked |

**Verdict**
- **Blocked** — any P0.
- **Approve with changes** — no P0, but any P1, or score < 85.
- **Ship it** — no P0 or P1 and score ≥ 85.

Prototype ceiling: a clickable prototype rarely exceeds ~90 because some heuristics can only be partly exercised; say so rather than inflating.

## 5. Baseline file

`leo-design-baseline.json`, written each run, read for regression:

```json
{
  "schemaVersion": 4,
  "date": "YYYY-MM-DD",
  "target": "<url or path>",
  "lenses": ["visual-base", "usability", "code"], "mode": "Operate",
  "independent": true,
  "designScore": 74,
  "usability": { "total": 29, "max": 40, "pct": 72.5, "na": [] },
  "visual": { "pct": 75, "dimensions": { "hierarchy": 3, "brand": 2, "composition": 3, "typography": 3, "density": 2, "colour": 4, "affordance": 3 } },
  "aiSlop": "B",
  "floor": { "F1": "pass", "F2": "fail" },
  "verdict": "Blocked",
  "findings": [{ "id": "F-001", "severity": "P0", "lens": ["C"], "category": "color", "rule": "F3-contrast", "title": "..." }]
}
```

Regression: compare with the newest older baseline for the same target. Report the score delta, per-dimension and per-heuristic deltas, findings new and resolved (match on `rule` + screen). Scores from runs with different lenses are not comparable; say so instead of printing a delta.
