# Scoring and report

One visual number V out of 100, built from the seven critique dimensions,
gated by the floor and the concept veto. This is the shared visual base:
on communication surfaces V is the review score; on Operate surfaces the
product review composes V with its usability score U (design score =
round(0.5·U + 0.5·V)) and completeness findings cap without a second
visual vote. Show every step of the arithmetic.

## Dimensions

Each dimension scores 0–4: 4 genuinely excellent, nothing to add; 3 good,
minor gaps; 2 partial, real gaps; 1 mostly failing; 0 absent. A finding
caps its dimension: P0 or P1 caps at 2, P2 at 3, P3 never caps. Most
real surfaces land at 50–80%.

Weights change by mode; the dimensions do not.

| Dimension | Persuade/Read/Experience | Operate |
|---|---|---|
| Hierarchy | 20% | 15% |
| Brand consistency | 15% | 5% |
| Composition | 15% | 15% |
| Typography | 15% | 10% |
| Information density | 15% | 20% |
| Colour | 10% | 10% |
| Affordance | 10% | 25% |

Operate weights affordance and density because the surface is a tool:
state visibility, target clarity and scanability under real data outrank
brand expression. Floor gates are identical in every mode; Reflex
defaults keep their waiver rule, and conventional Operate layout is not a
Reflex hit.

Score = Σ weight × (dimension / 4 × 100), rounded. A dimension with
nothing to judge (no colour decision to make on a text-only Read page)
scores 4, not n/a; a dimension that should exist and does not is a
finding, not an exemption.

## Caps and verdict

- Any P0, floor failure or concept veto: score capped at 59, verdict
  **Blocked**.
- **Approve with changes**: no P0, but any P1, or score under 85.
- **Ship it**: no P0 or P1 and score at least 85.
- Bands: 90–100 excellent, 75–89 good, 60–74 needs work, 0–59 poor or
  blocked. Never round up into a band.

## Slop grade

Reported on its own, from unwaived detector clusters
(`detector-rules.md`): A no unwaived cluster; B one local cluster; C two
clusters or one carrying the hero/cover; D the template is the design;
F slop plus a floor failure. One line of verdict with the grade, naming
the clusters that earned it.

## Baseline file

`leo-visual-baseline.json`, written each run beside the report, read for
regression:

```json
{
  "schemaVersion": 1,
  "date": "YYYY-MM-DD",
  "target": "<url, path or deck>",
  "surface": "web",
  "modes": { "hero": "Persuade", "docs": "Read" },
  "independent": true,
  "score": 74,
  "dimensions": { "hierarchy": 3, "brand": 2, "composition": 3,
    "typography": 3, "density": 2, "colour": 4, "affordance": 3 },
  "slopGrade": "B",
  "floor": { "contrast": "pass", "invented-facts": "pass" },
  "veto": false,
  "verdict": "Approve with changes",
  "findings": [{ "id": "V-001", "severity": "P1", "dimension": "brand",
    "rule": "cream-palette", "where": "hero", "title": "..." }]
}
```

Regression compares only runs of the same target, surface and mode set:
report the score delta, per-dimension deltas, and findings new and
resolved (matched on rule + where). Different modes, no delta — say so.

## Report shape

1. Header: surface, mode per section, independent or not, what was not
   rendered or not verified.
2. Verdict and score, dimension table, slop grade, one-line reason.
3. Cold passes: five-second and thirty-second takeaway, mirror test,
   concept veto or its absence.
4. Floor pass/fail; facts-only lint red/yellow/collision as facts.
5. Findings P0 first: ID, severity, dimension or rule id, where,
   evidence, problem, why it hurts this audience, concrete fix,
   confidence. Five to ten well-evidenced beat twenty vague.
6. Detector hits: unwaived clusters, verified waivers, stale ignores.
7. Quick wins: three to five fixes under thirty minutes each.
8. Decided, not graded down; blockers put to the user after the report,
   before the fix handoff.
9. One-line summary: "Visual review: <verdict>, score X/100, slop G,
   N findings (p0/p1/p2/p3), mode <mode>." On an Operate surface run
   standalone, the verdict line reads "visual base only — full product
   verdict requires the Operate lens" and no Ship-it is issued.
