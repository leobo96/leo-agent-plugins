# Running a score-to-max goal unattended

Read this before starting a corpus goal that must run with nobody answering. It fixes what the run may do alone, what "done" means, and the cycle to follow. Process steps stay in `optimal-process.md`; decisions stay in `decision-rules.md`.

## Write the goal as a condition a hook can check
A goal like "complete the wave" cannot be proven, so a Stop hook keeps reading the same verdict ("not complete") and the run stalls. State it as a measurable condition:

> Done when (1) every row of the layers in scope is at its max score, or carries a **blocked** record, (2) the full context run is green or every red is classified, (3) the artifact is published with the counts, and (4) the final report names the blocked rows.

**Blocked record:** `cause` (one of: needs a product decision, needs a product change not yet approved, external hand-off, scorer rules conflict, no seam), `owner`, and the one change that would unblock it. A row below max with no record is not done. A row with a record counts as finished work, not as a failure.

## What the run may do without asking
The goal text grants these once; never ask again while it is active.
- Score and rescore with read-only scorer agents: `general-purpose`, standard model, one per chunk of about 20 specs, using the read-pass brief in rescore mode and the decided rules. Scorers never edit. Do not edit a spec while a scorer is reading it.
- Edit any spec, shared helper, fixture and `contexts.json`; move a test or a whole spec between layers; split a spec.
- Make small behavior-neutral product edits: `data-testid`, accessible names, roles, landmarks, exported constants a spec needs, and glossary keys for copy a spec has to retype.
- Commit and push to the working branch. Draft PR only, never ready or merge.
- Run the contexts and the single-spec reruns below.

It may not: change product behavior, weaken a claim nothing else asserts, ask the user a question, or finish with rows that are neither at max nor blocked.

## The cycle
1. **Worklist.** From the latest scores, take every row below max. Group by spec, then by cause. Cheap and shared causes first (a helper used by many specs, a held clock, an exact match), then one-off edits spec by spec. Read each spec before editing it; use the scorer's line numbers as a pointer, not as truth.
2. **Edit in batches, gate statically.** Biome and the type check only, after each spec. Commit as you go. No Playwright in this step (see `optimal-process.md`, step 4).
3. **Coverage check before any run.** `node scripts/check-e2e-contexts.mjs`: an unassigned spec is never run by a context, so its score is unproven. Assign it, regenerate the context tasks, and run it once. Re-run the check after every move or new spec.
4. **Run against the built artifact, never the dev server.** Test-optimization work is judged on the build (`next start`, as CI runs it): the dev server compiles each route on first use, so it adds cold-compile timeouts, aborted `goto` calls and failures that appear only under load, none of which the deployed app has. Contexts always run on the build (`pnpm e2e:ctx <context> --build` once, again after any product-code change). Targeted reruns of failed specs use the same build: run Playwright with `E2E_DEV_SERVER` unset so it starts `pnpm start` on the existing `.next`, and rebuild first when product code changed since the build. The dev server stays for a coder's quick check of a spec it just wrote; a red seen there is re-verified on the build before it is classified, and a pass there proves nothing about the build.
5. **Run every context.** One background script, one context at a time, 8 workers, a log per context and a progress file; one Monitor on the progress file that reports failures and the end marker. Build once, on the first context, and again when product code changed. Show a progress bar when asked: contexts done of total and failures.
6. **Triage all reds together.** Classify each: regression, outdated, flaky, load noise. Read the error, not only the title. Rerun the failing tests alone on the built app (2 workers, `E2E_DEV_SERVER` unset). A test that passes alone was load noise: note it, never edit it to turn it green. A test that fails alone, also on the committed file, is order-dependent: record it as a hermeticity defect. Fix the rest together, rerun only the failed tests. Rerun a whole context only when the failures are so many that the context is about as fast.
7. **Rescore what changed.** Independent scorers read only the specs touched since their last score. Merge their rows into the artifact by spec and title; matching by title can miss a few, so count the misses.
8. **Publish the artifact each iteration.** Counts below max, what changed, run results, what is unverified.
9. **Loop** until the done condition holds. Each pass must lower the number of rows below max that have no blocked record, or add a blocked record; a pass that does neither means stop and report.

## Stopping
- Stop only when the done condition holds. A Stop hook repeating "not complete" is not a blocker by itself: look at the count of rows with neither max nor a blocked record. If it is above zero, keep working. If it is zero, the condition holds: publish and report.
- If nothing can be edited without a decision the grant above does not cover, mark those rows blocked, publish, and report once. Do not repeat the same report on every hook verdict.
- Time and token limits: state them in the goal. At the limit, publish, report the blocked and the untouched rows separately, and say it was a limit.

## Pitfalls seen in practice
- A heavy task in another checkout (`turbo run check`) slows the machine: on the dev server the first compile times out ("Timed out waiting 120000ms from config.webServer") and specs fail only under 8 workers. This is the main reason to use the build; on the build, a red that passes alone is load noise, and one that fails alone is real.
- macOS `sed -i` needs an empty suffix argument; use a script or the editor instead.
- A held page clock (`page.clock.install` or `setFixedTime`) must be set before the first `goto`. An offer or date built from the real clock in a mock must take the same fixed `now`.
- A retry that gives the same two numbers as the first run is a stable result, not a race. Print what produced the number (node, class) in the assertion message before deciding.
- Moving a spec between folders changes its relative imports and its `contexts.json` entry; the manifest lists specs by name inside brace globs.
- Scorer notes can contradict each other (retype a value, or stop recomputing it). Pick the rule in `decision-rules.md`; if none applies, mark the row blocked with cause `scorer rules conflict`.
- A scorer that did not open a helper scores the helper's effect provisionally; say so in the artifact.
