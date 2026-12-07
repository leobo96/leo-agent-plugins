# Plan (refreshed against origin/main 5593f75): remaining restructure

Supersedes the earlier plugin/ subfolder plan.

## Already done on main
- #29 split Plannix skills into the `leo-plannix` plugin (`./plannix`, depends on `leo`).
- #30 removed remaining Plannix examples from generic skills.

## Dropped: moving evals out of the payload
`claude plugin eval` looks for evals in a directory below the plugin (`--eval-dir`, default `evals/`) and writes results to `<plugin>/<dir>/results/`. First-party tooling assumes evals live inside the plugin. Evals are never loaded into context, so the cost is install size only (about 5MB of disk). Not worth fighting the tool. Revisit only if install size becomes a real problem.

## Remaining (all small, independent sub-PRs)
1. Merge `leo-product-eng-scaffold-backend-module` and `leo-new-es-module` into one generator skill with an argument (shared template, different generators). Update their evals.
2. Fold `leo-ci-wait` into `leo-product-eng-ci-failure-fixer` (1KB, same CI-watching domain). Update its evals and cross-references.
3. `leo-product-design-reviewer-critique-review`: consolidate `reference/` (6 files) and `references/` (9 files) into one folder; fix links.
4. Generate `ENFORCEMENT.md` and keep `INVENTORY.md` from the scripts instead of by hand (the enforcement map script already exists).

## Not doing (verified by reading bodies)
Design trio, pre-PR quartet, git trio, plan-fixes/umbrella-fixes, test skills: distinct triggers or shared building blocks.

## Tests
`tests/run.sh` green after each sub-PR (it checks frontmatter, agent preloads and README listings); grep every renamed skill name across the repo; run the affected evals.

## Estimate
About 1 hour per sub-PR; items 1 to 3 are tier S/M, item 4 depends on what the generator already covers.
