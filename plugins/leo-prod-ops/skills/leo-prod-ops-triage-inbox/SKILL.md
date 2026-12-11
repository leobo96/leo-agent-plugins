---
name: leo-prod-ops-triage-inbox
description: Use when asked to triage error monitoring, the support inbox and failing CI together, or "what's broken", "morning triage", "inbox triage". Opens a tracker umbrella issue, root-causes every item with a comment each, resolves log-only ones, specs the rest as sub-issues, then stops. Never implements.
argument-hint: "[--since 7d]"
---

# Triage inbox

Dispatcher over three sources: error monitoring, the support inbox and CI. It opens an umbrella issue, documents every item in it, ranks and groups the items into spec sub-issues, saves a global plan, then stops. It never implements: no implementation worktree, no code edit, no branch, no PR. The per-source skills do the root-causing; a later, separate run implements from the issues. A source that is not authorized is listed as "unavailable" and skipped, never guessed; a source whose CLI is missing is set up from its adapter skill first. `--since` sets the window for every source (default 7d). If the `tracker` dependency is not connected, stop before collecting and say so: the tracker is the output.

Values: the repo's vocabulary keys `Error monitoring`, `Support inbox`, `Tracker`, `Tracker key`, `Base branch`, `Release branch`, `Issue language`. Any repo-specific query value comes from the repo's own working skill. Commands are in `references/triage-inbox-execution.md`.

## Run to completion
One run covers every step for every item of every source and ends with one closing ask-user, nothing before it. Do not stop, summarize or ask between steps. Before the report check: every item has a verified cause or "unclear" with its checks listed; every support item of the narrowed pull is read in full, not sampled; every log-only, fixed and transient item is resolved in the monitor; every deferred item has a created or linked issue under the umbrella. Where a recommended option exists and is inside these rules, take it and report it; the person's earlier answer to the same kind of question stands. Customer replies, a prod apply, a legal or cancellation signal, a write outside the tracker and the monitor, and anything that reaches the release branch stop and ask.

## 1. Collect (read-only, no ask)
Pull the three sources in parallel, then hand off per row: error monitoring to `leo-prod-ops-prod-error-triage` and `leo-prod-ops-nonprod-error-triage`; support tickets to `leo-prod-ops-write-support-articles` when recurring, else a bug row; failing CI to the CI-failure fixing skill. See `references/triage-inbox-execution.md`. Zero items across all sources: report that, create nothing, stop.

## 2. Open the umbrella issue (first write)
Load the `tracker` dependency and follow its issue-authoring rules. Create one umbrella issue titled for the outcome and the date ("Triage inbox <date>" in the `Issue language`). Visible part: TL;DR and the list of collected items. Agent block: the **draft plan of action**; step 6 replaces it with the final plan. Check for an existing open umbrella for the same period first and reuse it: a re-run adds comments only for items it has no comment for yet, and updates a sub-issue rather than duplicating it. Link or update existing tracker issues for the same monitor id, message or spec name instead of creating new ones. Every issue the run creates is assigned to the developer who ran the triage and added to the tracker's current cycle, and every one except the umbrella is a sub-issue of it; when the tracker has no cycle or the developer cannot be resolved, say so in the report instead of leaving the field silently empty. The flags come from the `tracker` dependency's adapter.

## 3. Investigate every item, one comment each
Never stop after the top item and never ask which is next. Items are independent, so investigate them in parallel with read-only subagents, one brief per item; you write the comments and own every claim. Run the checks of `references/triage-inbox-execution.md`, section "Root-cause checks", to the end: reference data, the customer's own records, history, logs, the day's commits, a staging reproduction and a recompute of any moving number, all read-only and without asking. Open each issue's latest event and each support item in full: titles and search metadata are not a root cause. A hypothesis is not a cause until a check confirms it.

Then leave one comment on the umbrella per item: source and id, evidence, root cause with `file:line` or "unclear" naming each check run with its result, class, impact, proposed outcome. Classes: regression, outdated, flaky, unclear, log-only, support-question. Outcomes: fix (names files and the test layer), resolve (log-only), quarantine (flaky), defer, answer the customer, already fixed (names the commit).
- Search metadata alone is "Unverified" and its class is a guess. Zero users plus an error-level log from our own code is `log-only`.
- Customer data: ticket ids only, no names, emails or message text.
- A comment is final evidence, not a note: someone reading only the umbrella must be able to act on it.

## 4. Rank
Once every item has its comment, rank them in one table on the umbrella: source, item, evidence, impact, class, outcome. Order: prod user or revenue impact, then CI red on the base or release branch, then customer-reported, then non-prod errors.

## 5. Group and spec
Group items that share a root cause, across sources too: the same title with different ids is one group, "same root cause" only after comparing stack traces. For each group whose outcome is fix, quarantine or defer, create a sub-issue of the umbrella as a spec so an implementer needs no re-investigation. Resolve, answer-the-customer and already-fixed items get no sub-issue and are listed in the plan.
- Visible part: the problem (who is hit, what they see), impact numbers, yes/no acceptance criteria.
- Agent block: every item id in the group, root cause with `file:line`, emitting code and caller, evidence, fix approach, files to touch, test layer, risks and edge cases, the prior fix if any, the checks that prove it, and "Next concrete steps" (at most four, each startable the same day) whenever a check could not be completed.
- Priority from the rank; team, project and assignee from the umbrella; a label for the class. Never move an issue to a human-only status.

## 6. Global plan of action
When every group is spec'd, write the plan and save it in the umbrella's agent block, replacing the draft: fix order, dependencies, what runs in parallel, rows that need a prod go or a schema step, then the build mechanics:
- one umbrella PR into the `Base branch`, opened as a draft;
- every follow-up of the umbrella (an item left open, a decision settled later, a second pass) goes into that same umbrella PR, never a second PR and never left undone: when an item needs a decision, ask it, then finish the item in the umbrella PR;
- **Leftovers leave the umbrella.** An issue the umbrella PR did not fix (cause unverified, no code change, a data case, a decision pending) is moved to the tracker's triage status and detached from the parent (`--clear-parent`), so the umbrella lists only delivered work. Before detaching, copy the investigation into the issue itself as one comment titled with its origin (the umbrella key, the date): the parent's lines about it, what the run verified, what is still open, the outside links (support conversation, monitor id). The issue keeps its own history; nothing lives only in the parent.
- **Clean the umbrella at the end.** Rewrite its description to the final state (delivered sub-issues with their status, the leftovers named as moved to triage, what was already covered, the monitor issues closed, the PR that replaced another), replace the progress comments with one final-state comment and delete the stale ones, only after their content is in the final comment or the issues.
- one worktree per sub-issue, branched off the umbrella branch, each squashed into it; sub-PRs never run CI;
- the checks to run at the end, and the "to do after the fix" list (customer replies).

Take the recommended implementation mode (subagent-driven: one coder per sub-issue and a reviewer on each, or the main agent) and record it in the plan. A plan with more than about ten sub-issues says which to do first and which can wait.

## 7. Resolve, then stop and report
Resolve in the monitor, without asking, every log-only, already-fixed and vendor-transient item (in the next release when supported, reason and key in the note). Do not implement. Do not open a worktree, branch or PR: the plan only describes them. Do not reply to customers. Implementation starts only from a new instruction that names the umbrella issue.

## Chat output
A short summary with emoji, result first: 🧾 umbrella issue link, 🔎 items investigated, 🧩 groups and sub-issue keys, ✅ rows resolved in the monitor, 🔥 top of the ranking, ⚠️ what is unverified, 🗺️ the plan and the chosen implementation mode. Then one ask-user, recommended first: yes, give me a prompt to paste in a new session, or no. The prompt names the umbrella issue key, says to read its plan and comments and each sub-issue first, repeats the chosen implementation mode and the repo's rules (draft PR only, done gate), and tells the new session not to re-investigate.
