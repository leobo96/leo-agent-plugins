# Optimizing test import time

For a suite whose cost is module loading, not assertions. The method took a backend services package from **495s to 73s** of summed import (CI Tier 1 9m25s to 5m38s) in three changes. Every number was measured; the two hypotheses that felt most obvious were both wrong.

## The one rule: never act on a graph metric, measure time
A dependency graph says an edge exists, not that it costs anything. Two changes cut the graph sharply and bought nothing: lazy-importing the registry in `registryMiddleware` (177 to 13 files reaching it; 618ms to 651ms) and stripping one module's router export (one barrel edge gone; no time change). Both were reverted. Probe, measure, revert if flat, before writing a spec around it.

## Step 1: is it imports at all?
Run `pnpm -C <pkg> exec vitest run 2>&1 | grep Duration` (or the repo's related-test command). Vitest reports `import`, `transform` and `tests` separately, summed across worker threads (so they exceed wall clock, as expected): `Duration 88.40s (transform 23.21s, import 494.95s, tests 24.70s)`. Import at 91% of the work means this applies; tests dominating means optimize the tests. Do not use `--reporter=json`: its per-file `duration` excludes import time, reporting 88s against 511s of wall clock.

## Step 2: concentrated or spread?
Measure how many modules each test file's import graph reaches, following **value imports only** (type-only imports are erased). A bimodal distribution is the signal: here 467 files under 50 modules and 45 over 300, a cliff not a gradient (a 977-module test imported in 35s, a small one in 1.9s). Confirm by timing the groups separately: the 45 heavy files cost more wall clock (200s) than the other 467 combined (114s). A flat distribution has no target: say so and go after CI-level wins (sharding, container and install caching).

## Step 3: find what drags the graph in
Walk each test's imports transitively to a suspected root (a DI container, god-object or app entry) and count the first-hop module the chains pass through (here 171 of 177 chains through one file). The usual culprit is a **barrel that re-exports something heavy**: a module's `index.ts` exported its router, the router imports the DI middleware, so importing any symbol from the barrel built the whole composition root. Check consumers before assuming the export is load-bearing: those 38 router symbols had 4 consumers (three app entry points and one test) and taxed 512 test files.

## Step 4: the fixes, in order of payoff
1. **Move the heavy thing out of the barrel** (routers left `modules/` for `src/apps/<app>/routes/`): graph 84 to 30 average, import 495s to 136s.
2. **Extract logic out of wiring files** so tests import the logic, not the entry point: a `main` / `handler` file's pure functions go in a `.ch.ts` / `.qh.ts` taking deps as parameters.
3. **Delete tests of the composition layer** (step 5).
4. **Last resort: stub inert heavy leaf deps** (error-monitoring SDK, telemetry) in the test config, only where `leo-qa-test-architecture-rules` allows it (never a vitest `alias` or `test-stubs/` module). It works once; check there is still a tail before repeating.

## Step 5: the tests that should not exist
The largest single win was deleting 14 files (3% of the suite, about 94% of its import cost), not optimizing them. A test that resolves a DI token to assert `typeof x.method === "function"`, mounts a router to assert a status code, or parses one envelope through an event union asserts that wiring is wired: tsc proves the types and a deploy proves it resolves.
- **Subject vs baggage:** a test whose *subject* is the heavy thing is legitimately heavy. Delete those that pull the graph incidentally, to reach a schema or pure function sitting in the wrong file.
- **Name the cost.** Deleting these dropped authorization coverage for two regressions that had shipped to production: a decision for the human, not a side effect. State what is lost and put it somewhere trackable before deleting.

## Traps
- **A clean `tsc` is not a green light.** Pointing a router at its own module barrel type-checked and was a live temporal-dead-zone hazard (the repo's `module-cycles.test.ts` bans it; it once returned 500s in production). Run the architectural guards.
- **Machine load invalidates measurements:** the same suite measured 88s, 196s and 383s within an hour at load average 33. Take before and after minutes apart under the same conditions and discard loaded runs.
- **Phase ordering can be impossible:** promoting exports first and moving files second violated a guard in the intermediate state. Check each phase's end state is legal before promising independently green phases.
- **Wall clock hides the win locally:** 8 cores amortise import about 5.6×, so a 73% import cut showed as −16% local wall; CI's contended runner is where it lands.

## What to report
Import summed vs wall, before and after; the graph distribution; and the CI job's own duration, the number anyone else will care about.
