---
name: leo-prod-ops-triage-inbox
description: Use when asked to triage error monitoring, the support inbox and failing CI together, or "what's broken", "morning triage", "inbox triage", "check prod and CI". Opens a tracker umbrella issue, deep-investigates every item with a comment each, ranks and groups them into spec sub-issues, saves a global plan of action, then stops with an emoji summary. Never implements.
argument-hint: "[--since 7d]"
---

# Triage inbox

Dispatcher over three sources: error monitoring, the support inbox and CI. It opens an umbrella issue, documents every item in it, ranks and groups the items into spec sub-issues, saves a global plan, then stops. It never implements: no worktree, no code edit, no branch, no PR. The per-source skills do the root-causing; a later, separate run implements from the issues. A source that is not authorized is listed as "unavailable" and skipped, never guessed. `--since` sets the window for every source (default 7d). If the `tracker` dependency is not connected, stop before collecting and say so: the tracker is the output.

Values: the repo's vocabulary keys `Error monitoring`, `Support inbox`, `Tracker`, `Tracker key`, `Base branch`, `Release branch`, `Issue language`. Any repo-specific query value comes from the repo's own working skill. Commands are in `references/triage-inbox-execution.md`.

## 1. Collect (read-only, no ask)
Pull the three sources in parallel, then hand off per row: error monitoring to `leo-prod-ops-prod-error-triage` and `leo-prod-ops-nonprod-error-triage`; support tickets to `leo-prod-ops-write-support-articles` when recurring, else a bug row; failing CI to the CI-failure fixing skill. See `references/triage-inbox-execution.md`. Zero items across all sources: report that, create nothing, stop.

## 2. Open the umbrella issue (first write)
Load the `tracker` dependency and follow `leo-product-pm-create-tracker-issue`. Create one umbrella issue titled for the outcome ("Fix what broke in prod, support and CI on <date>"). Visible part: TL;DR and the list of collected items. Agent block: the **draft plan of action** (sources pulled, how the items will be investigated, grouped and fixed); step 6 replaces it with the final plan. Check for an existing open umbrella for the same period first and reuse it: a re-run adds comments only for items it has no comment for yet, and updates a sub-issue rather than duplicating it. Link or update existing tracker issues for the same monitor id, message or spec name instead of creating new ones.

## 3. Investigate every item, one comment each
Never stop after the top item and never ask which is next. Items are independent, so investigate them in parallel with read-only subagents, one brief per item; you write the comments and own every claim. For each item run a deep, read-only investigation, in order: already fixed on the base or release branch; lifetime evidence of the issue itself; history of the same key in the log (an earlier fix with a gap is the usual cause of a repeat); the emitting code and its caller; existing tracker work, linked and not duplicated. Verify each claim with a read-only look before believing it.

Then leave one comment on the umbrella per item: source and id, evidence, root cause with `file:line` or "unclear, missing: <what>", class, impact, proposed outcome. Classes: regression, outdated, flaky, unclear, log-only, support-question. Outcomes: fix (names files and the test layer), resolve (log-only), quarantine (flaky), defer, answer the customer, already fixed (names the commit).
- Search metadata alone is "Unverified" and its class is a guess. Zero users plus an error-level log from our own code is `log-only`.
- Customer data: ticket ids only, no names, emails or message text.
- A comment is final evidence, not a note: someone reading only the umbrella must be able to act on it.

## 4. Rank
Once every item has its comment, rank them in one table on the umbrella: source, item, evidence, impact, class, outcome. Order: prod user or revenue impact, then CI red on the base or release branch, then customer-reported, then non-prod errors.

## 5. Group and spec
Group items that share a root cause, across sources too: the same title with different ids is one group, "same root cause" only after comparing stack traces. For each group whose outcome is fix, quarantine or defer, create a sub-issue of the umbrella as a spec so an implementer needs no re-investigation. Resolve, answer-the-customer and already-fixed items get no sub-issue and are listed in the plan.
- Visible part: the problem (who is hit, what they see), impact numbers, yes/no acceptance criteria.
- Agent block: every item id in the group, root cause with `file:line`, emitting code and caller, evidence, fix approach, files to touch, test layer, risks and edge cases, the prior fix if any, the checks that prove it.
- Priority from the rank; team, project and assignee from the umbrella; a label for the class. Never move an issue to a human-only status.

## 6. Global plan of action
When every group is spec'd, write the plan and save it in the umbrella's agent block, replacing the draft: fix order, dependencies, what runs in parallel, rows that need a prod go or a schema step, then the build mechanics:
- one umbrella PR into the `Base branch`, opened as a draft;
- one worktree per sub-issue, branched off the umbrella branch, each squashed into it; sub-PRs never run CI;
- the checks to run at the end, and the "to do after the fix" list (resolve monitor issues, customer replies).

Ask via ask-user how to implement, recommended first: subagent-driven (one coder per sub-issue, a reviewer on each) or the main agent. Record the answer in the plan. A plan with more than about ten sub-issues says which to do first and which can wait.

## 7. Stop and report
Do not implement. Do not open a worktree, branch or PR: the plan only describes them. Do not resolve monitor issues or reply to customers. Implementation starts only from a new instruction that names the umbrella issue.

## Chat output
A short summary with emoji, result first: 🧾 umbrella issue link, 🔎 items investigated, 🧩 groups and sub-issue keys, 🔥 top of the ranking, ⚠️ what is unverified, 🗺️ the plan and the chosen implementation mode. Then one ask-user, recommended first: yes, give me a prompt to paste in a new session, or no. The prompt names the umbrella issue key, says to read its plan and comments and each sub-issue first, repeats the chosen implementation mode and the repo's rules (draft PR only, done gate), and tells the new session not to re-investigate.
