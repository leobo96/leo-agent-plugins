# Weighted health score

Distilled from gstack (MIT) `health`; a rewrite, not a copy. Use when a single 0-10 number and a trend help. Wrap the repo's existing tools; add none.

| Category | Weight | 10 | 7 | 4 | 0 |
|---|---|---|---|---|---|
| Type check | 22% | clean | under 10 errors | under 50 | 50 or more |
| Lint | 18% | clean | under 5 warnings | under 20 | 20 or more |
| Tests | 28% | all pass | over 95% pass | over 80% | 80% or less |
| Dead code | 13% | clean | under 5 unused | under 20 | 20 or more |
| Shell lint | 9% | clean | under 5 issues | 5 or more | skip |

Count from the complete captured output, not the displayed tail. A zero match count never makes a non-zero checker exit "clean": keep the failure and its diagnostics. A runner that reports only an exit code scores 10 on exit 0 and 4 otherwise.

**Composite:** compute it in code, not by hand. A skipped category (tool not installed) is `null` and its weight is redistributed proportionally across the scored ones. Always list the checked and unavailable categories with reasons, and label a composite with skips "partial coverage". If no check ran, report "N/A, no checks ran": no number, no trend.

Persist each run (date, per-category score, composite) and show the trend; flag a drop of a category more than the week's noise, and recommend the single highest-weight fix first.
