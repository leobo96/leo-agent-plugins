# Improving this skill: the eval system

The offline benchmark says whether a change made reviews better or worse; the feedback log says which change to try. Never edit a rule because of one review: change the skill only when a metric moves or a pattern repeats.

## Loop A: offline benchmark (`evals/leo-product-design-reviewer-critique-review/<case>/`)

Each case is a fixture page with an answer key (`prompt.md`, `case.yaml`, `graders/`, `files/`, `place-files.sh`).

| Case | Measures |
|---|---|
| `seeded-defects-gift-flow` | Recall and severity: 10 seeded defects; floor failures are P0, verdict Blocked, score ≤ 59 |
| `clean-control-settings` | Precision: not Blocked, no P0/P1, score ≥ 80, token-defined values not flagged |
| `respects-recorded-decisions` | A recorded vote is listed as decided, not as a finding |
| `ai-slop-landing` | Slop grade ≤ C, invented claims flagged |
| `canvas-mode-seeded-boards` | Missing states, a dead button, an unconfirmed destructive action: Blocked, score ≤ 59 |
| `built-ui-mode-missing-states` | Unbuilt canvas states and a 28px floor failure; honest when it cannot render |

Metrics per run (record in `evals/results/<date>.json`), with targets:
- Recall ≥ 0.9; severity accuracy ≥ 0.8 (P0 exactly, ±1 otherwise).
- Precision proxy = 1 − (P0/P1 findings on the clean control) = 1.0.
- Decision respect = 1.0; verdict accuracy = 1.0.
- Score stability: spread over 3 runs of one case ≤ 6 points.
- Cost in tokens and minutes: a rule that doubles cost for no metric gain gets cut.

Run with skill-creator ("run the leo-product-design-reviewer-critique-review evals"; snapshot the skill first so the old version is the baseline) or the CLI from the plugin root: `claude plugin eval . --tag leo-product-design-reviewer-critique-review --scaffold --trust-plugin --allow-tools Bash Write`. A change ships only if no metric drops below target and one improves; record before and after in CHANGELOG.md.

## Loop B: real-world feedback (`evals/leo-product-design-reviewer-critique-review/feedback.jsonl`)

Every real review appends one line per finding (SKILL.md section 9): accepted, rejected (with reason), deferred or missed. Every 5 reviews, or when asked to improve the skill:
1. **Acceptance by rule** = accepted / (accepted + rejected). A rule under 70% with ≥5 data points is reworded, demoted a severity or scoped.
2. **Misses.** A rule missed twice becomes a checklist item or escalation trigger and a seeded defect in the benchmark.
3. **Cross-review agreement.** Log the overlap of two independent reviews of one target; findings one lens alone caught show which lens to strengthen.
4. **Score calibration.** Compare the score with the user's verdict; systematic drift means re-anchoring the scoring, then re-running Loop A.
5. Make the change, run Loop A, record the metrics in CHANGELOG.md.

## Provenance

Merged and rewritten from impeccable `critique`, gstack `leo-design-review` v2.0.0 (MIT, © 2026 Garry Tan) and `emil-ui-review`. Credits in NOTICE.
