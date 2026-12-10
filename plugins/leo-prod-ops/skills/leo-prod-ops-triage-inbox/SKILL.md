---
name: leo-prod-ops-triage-inbox
description: Use when asked to triage error monitoring, the support inbox and failing CI together, or "what's broken", "morning triage", "inbox triage", "check prod and CI". Ranks every item across the three sources, root-causes each one, then opens one draft umbrella PR with the fixes.
argument-hint: "[--since 7d]"
---

# Triage inbox

Dispatcher over three sources: error monitoring, the support inbox and CI. It ranks, investigates every row, then ends in one draft umbrella PR. The per-source skills do the root-causing and fixing. A source that is not authorized is listed as "unavailable" and skipped, never guessed.

Values: the repo's vocabulary keys `Error monitoring`, `Support inbox`, `Tracker`, `Base branch`, `Release branch`, `Issue language`. Any repo-specific query value comes from the repo's own working skill. Commands are in `references/triage-inbox-execution.md`.

## 1. Collect (read-only, no ask)
Pull the three sources in parallel, then hand off per row: error monitoring to `leo-prod-ops-prod-error-triage` and `leo-prod-ops-nonprod-error-triage`; support tickets to `leo-prod-ops-write-support-articles` when recurring, else a bug row; failing CI to the CI-failure fixing skill. See `references/triage-inbox-execution.md`.

## 2. Rank
One table, highest first: source, item, evidence, impact, class. Class is one of regression, outdated, flaky, unclear, log-only, support-question. Verify each claim with a read-only look before believing it.
- Same root cause across sources is one row; the same title with different ids is one row listing every id, "same root cause" only after comparing stack traces.
- Evidence that is search metadata only goes under "Unverified"; its class is a guess. Zero users plus an error-level log from our own code is `log-only`.
- Rank by prod user or revenue impact, then CI red on the base or release branch, then customer-reported, then non-prod errors.

## 3. Investigate every row
Every row gets a read-only root cause or an explicit "unclear, missing: <what>". Never stop after the top row and never ask which row is next. Per row, in order: already fixed on the base or release branch; lifetime evidence of the issue itself; history of the same key in the log (an earlier fix with a gap is the usual cause of a repeat); the emitting code and its caller; existing tracker work, linked and not duplicated.

Each row ends as: fix (names files and the test layer), resolve (log-only), quarantine (flaky, with a tracker issue), defer (issue proposed via ask-user), answer the customer, or already fixed (names the commit).

## 4. Plan, then one umbrella PR
Show one table: row, root cause, evidence, action, tier. Ask the agent budget once. Ask for the go only for a tier L row, prod data, a schema or a persisted shape; a prod apply is always its own later go.

Then open ONE draft umbrella PR into the `Base branch` carrying every fix row, built in a temp worktree off the freshly fetched base. Sub-branches squash into it; sub-PRs never run CI. Rows that are resolve, defer, quarantine or customer replies go in the report, not in the PR. Execution rules: `references/triage-inbox-execution.md`.

## 5. Close the loop
Resolve log-only fixes in the next release; propose a tracker issue for every deferred row; reply to customers and on the tracker after the fix is pushed, in the `Issue language`; never move an issue to the repo's human-only status.

## Report
Result first, the ranked table with root cause and outcome per row, the umbrella PR link, what is unverified. Right after opening the PR ask via ask-user whether it was reviewed before it goes ready, merges or is back-ported. Close with one ask-user, recommended first.
