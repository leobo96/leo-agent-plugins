# Test corpus evaluation and optimization

The outcome of a full pass:
- **Every test classified** into `core` (the main happy path of one user goal, one per goal), `extra` (edge cases and UX around a goal) or `other` (`cosmetic`, `analytics`, `unit`, `component`, `harness`), and sitting in the folder of its class.
- **Every test scored** 0-2 on five criteria (C1..C5, 10 max), by agents that read the code.
- **Every C2 loss split**, so each test makes one claim, with each part classified.
- **Quality raised** to the target, or what is left below it named with its cause.
- **Run contexts regrouped** for runtime and cache.
- **An audit artifact** that shows every layer with its tests, scores and the reason for each lost point.

Repo values (spec root, context manifest, context command, timeouts module, critical tag) come from the repo's E2E values.

Related rules, not restated here:
- `leo-qa-test-architecture-rules`: E2E runs, plus the two context-run rules above it.
- `leo-qa-test-architecture-rules`, "Writing a 10/10 UI test": the fixes a coder applies.
- general coding: "Finish the whole planned pass before validating it" and "Apply a decided organization end to end".

## The rubric and the classes
One copy, in `references/corpus/rubric-and-classes.md` (C1-C5 scored 0-2 each, calibration, and the classes core, extra, cosmetic, analytics, unit, component, harness). Decide the classes in step 0, never re-decide.

## Where the rest lives (`references/corpus/`)
Read the matching file before working on its topic; do not work from memory.
- **`optimal-process`:** the ordered steps 0-8 with done-conditions. For an unattended goal also read **`unattended-run`** (what "done" means, the standing grants, the blocked-row record).
- **`decision-rules`:** every listed test is in scope; critical tests may be changed, split or moved under the product owner's delegation; no new component tests; unit moves need a seam; classify before splitting and split once; score by reading, always.
- **`audit-data-and-merge`:** the `DATA` object keyed by layer (`core`, `extra`, `cosmetic`, `analytics`, `unit`, `component`, `harness`), the row schema `{t, n, s, j, sc, w, c, x, k}`, the merge algorithm run once per iteration (rows from the fresh `--list`, match by path and title then stem, carry over `w` and `k`, unmatched rows get `sc: null`, never inherit a sibling's score) and the publish checks (patch `DATA` and the per-layer notes in one asserting script, grep the saved file for the new numbers, then publish).
- **`read-pass-brief`:** the scorer and classifier with C2 verdicts (Mode A is step 2, Mode B the step 4 rescore of changed specs). **`apply-pass-brief`:** one coder per journey (re-bucketing, C2 splits, trims, quality fixes, unit moves); the step 4 residual pass reuses it with only the remaining rows. **`classifier-brief`:** reclassification only, for example after a rebase. Not a template: an end-check script calling Playwright directly (validate through the context task, step 7).
- **`rubric-and-classes`:** the rubric, calibration and class definitions every brief points to.
- **`costs-and-sizing`:** approximate times and spend from the first run on about 3,100 Playwright tests.

## Dispatch hygiene (every agent)
- Fill every `{{...}}` placeholder, then grep the filled brief for a leftover `{{` or `LIST` before sending (a `<...>` is a format description and stays).
- Give each agent a unique report path in its own task line, never a shared round note, and state its file ownership and forbidden files.
- Readers append one line per test after each spec; the main session parse-checks every JSONL output at the merge.
- On a spend-limit stop, resume the same agents with SendMessage (their work is saved in the worktree), then size the next waves smaller.
