---
name: leo-product-pm-reviewer-prd-review
description: Use when auditing a PRD page written by leo-pm, checking problem statement, success metrics, acceptance criteria, tracker linkage and edge cases, and scoring each finding P0 to P3. Loaded by leo-product-pm-reviewer.
---
# PRD review

Audit one decided PRD page and the tracker work linked to it. The sidecar rules, the report file and the verdict format are in `leo-product-pm-reviewer`; this skill holds the PRD checks and the severity scale. Never rewrite the PRD: report, and let PM fix.

## What to audit
1. **Problem statement:** names who has the problem and the symptom they see, not the solution.
2. **Success metrics:** each is measurable, has a baseline or target, and says where it is read.
3. **Acceptance criteria:** each can be tested by someone who did not write it, with an expected result.
4. **Tracker linkage:** every decided requirement maps to a tracker issue, every issue traces back to a requirement, and the tracker follows the current PRD page version.
5. **Edge cases:** empty, error, permission and failure states are written down, and so is what is out of scope.

## Severity
- **P0:** the problem is missing or wrong, a core acceptance criterion is untestable, or a requirement has no tracker issue. Blocks building.
- **P1:** a metric is not measurable or a major edge case is missing. Fix before building starts.
- **P2:** an ambiguity with a safe default. Fix during the build.
- **P3:** wording or ordering. Note only.

## Output
One finding per issue, P0 first: observation, why it matters, fix. Count them as p0/p1/p2/p3 for the one-line summary in `leo-product-pm-reviewer`.
