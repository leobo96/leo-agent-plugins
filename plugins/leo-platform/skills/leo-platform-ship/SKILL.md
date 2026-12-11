---
name: leo-platform-ship
description: Use when asked to ship or merge and clean up a PR - opens the PR if none exists, runs the local gates, squash-merges, cleans up branch and worktree, back-ports, opens the draft promotion PR and documents the work in the tracker.
---

# Ship a PR

Ship a **feature** PR end to end. `$ARGUMENTS` is the PR number (or nothing: infer it from the current branch, opening the PR first when the branch has none). Roles come from the repo's vocabulary (the `repo-vocabulary` dependency): `<base>` is `Base branch`, `<integ>` is `Integration branch` (optional), `<release>` is `Release branch` (optional), plus `Tracker`, `Status after base merge`, `Typecheck command`, `Related-test command`. A missing role means skip the step that needs it and say so.

Invoking this skill is the consent to commit, push and open the PR when none exists (step 2) and to run the local gates. It is **not** the merge consent: before the squash-merge (step 5) show the plan in one block (PR, base, merge shape, the steps that follow) and ask once via ask-user; a yes covers the merge and the steps that follow it: taking a draft PR out of draft, the `<base>` to `<integ>` back-port when the base owes one (step 7), opening the promotion PR as a draft when none is open (step 7b, never ready or merge it), rebasing and lease-pushing an umbrella's other stacked sub-PRs after a sub-PR squash (step 6b), and creating or updating the PR's tracker issue and moving it to `Status after base merge` (step 8). The user's saved preferences may waive this confirmation (the `owner-preferences` dependency); an explicit "ship", "merge" or "land" in the current turn also counts as the yes. Creating a tracker project or attaching to an existing one is NOT covered: step 8 asks. Everything else stops and reports.

## Guard rails
- **Feature PRs only.** Never squash a long-lived branch pair: `<integ>` to `<base>` and `<base>` to `<release>` use `--merge` (a real merge commit). A PR whose head is `<integ>`, `<base>` or `<release>` stops with a line saying so.
- **Base is `<base>` by default.** `<integ>` only when told; never `<release>`. When the base owes a back-port, run it; do not refuse the PR. An existing PR based on `<integ>` is retargeted to `<base>` (`gh pr edit <n> --base <base>`) unless the developer said to keep it. A PR based on `<release>` stops: that promotion is a real merge, not a squash.
- **Umbrella sub-PRs ship into the umbrella.** A base that is none of those branches but is itself the head of an open PR into `<base>` is an umbrella branch: squash the sub-PR into it, never retarget it. Skip the back-port and promotion steps (the umbrella owes them on landing); step 8 documents the sub-PR but leaves its status alone. Never delete the umbrella branch or its worktree in step 6. After the merge, tick the sub-PR in the umbrella PR body and rebase the umbrella's other stacked sub-PRs (step 6b). Shipping the umbrella itself is a normal `<base>` ship.
- **PRs open as drafts** unless told otherwise. Absolute paths everywhere; the shell's cwd reverts between calls.
- **Never a bare force-push.** The only history rewrites are step 4's rebase and step 6b's sub-PR rebases, each pushed with `--force-with-lease=<branch>:<expected-sha>`. Branch and stash rules: `leo-platform-git-flow-release`, Git safety.
- **Error-monitoring issues the shipped work fixes:** with a `Release branch`, leave them open and linked: `leo-platform-promote` resolves them once the release deploy is green. Without one, resolve them yourself now (resolved in next release, reason = PR and tracker ID) when `Error monitoring` is set (the production error handling); the confirmed ship is the consent.

## Steps
Steps 1, 3, 4, 6b and 7 are detailed in `references/ship-execution.md`; the others cite their own file.
- **1. Sweep every worktree.**
- **2. No open PR yet? Commit and open one first** — see `references/open-pr.md` and `ship-execution.md`.
- **3. Local gates, including the quality gate verdict (tier M/L) and the security gate verdict for a security-relevant diff**.
- **4. Resolve the PR and read its state.**
- **5. Wait for checks, then merge** — see `references/wait-and-merge.md`. The merge needs a verdict from `leo-platform-merge-gate` first: `STOP` or `HUMAN-REVIEW` (a domain owner, a missing green run on the head SHA, missing PR-body evidence) ends the run, and invoking this skill never overrides them.
- **6. Clean up branch and worktree** — see `references/cleanup.md`.
- **6b. Rebase the umbrella's other sub-PRs** (umbrella sub-PR only).
- **7. Back-port if the base owes one.**
- **7b. Open the promotion PR if none is open** (base `<base>`, with a `Release branch`) — see `references/promotion-pr.md`.
- **8. Document in the tracker** — read `references/tracker-documentation.md` before touching the tracker; creating or attaching to a project still asks.
- **9. Finishing asks after delegated implementation** (tracker, error monitor and support-inbox notes, a PR that already exists): read `references/finish-after-delegated.md`; its outside writes are comments and notes only, never customer replies.

## Report
Read `references/report-format.md` before reporting. Checks run: see `references/ship-execution.md` for how to run and report each check.