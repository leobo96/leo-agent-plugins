---
name: leo-platform-merge-gate
description: Use when a PR is about to be merged or landed and a verdict is needed first. Decides per PR whether to auto-merge, ask a human to review or stop, with the reason and the person to ask. Report-only until the verdict is AUTO-MERGE.
---

# Merge gate

Output one verdict per PR: `AUTO-MERGE`, `HUMAN-REVIEW` (name the person to ask) or `STOP` (a blocker the developer must fix). Always give the reason on the same line. Roles come from the repo's vocabulary (`leo-constitution-repo-concepts`): `Base branch`, `Integration branch`, `Release branch`, `Human-only statuses`, `Domains`, `CI skips drafts`, `CI wait policy`, `UI PR screenshot policy`, `Tracker`.

## Rules
- **No verdict, no merge.** A verdict from an earlier turn expires when other turns intervene or the head SHA changes. Never merge from a background CI notification: consent and verdict belong to the current turn.
- **The release branch is always `HUMAN-REVIEW`.** A PR into `Release branch` is opened as a draft and handed over, never merged or marked ready here. Never squash a long-lived branch into another.
- **AUTO-MERGE needs all of:**
  - the developer's own saved preference allows merging their own PRs into this base;
  - the base is `Base branch` or `Integration branch`;
  - a completed, green run of the PR workflow whose `headSha` is the PR head (not just "no red check");
  - state `CLEAN`;
  - no domain owner missing.
- **Domain owners.** Work in an owned area (the `Domains` key) needs that owner, and a personal preference never overrides it. Anything a hook or the repo places with a human stays with a human, including `Human-only statuses`.
- **Evidence comes from the PR body**, never from memory. A user-visible diff (emails included) needs the review and the UI check done first, with the screenshots the `UI PR screenshot policy` requires. A journey feature needs its walk result in the body.
- **Invoking this skill is not consent to merge despite red checks.** Only an explicit "merge despite red checks" in the current turn overrides, and the report keeps the checks line failed.
- **Report every hit**, not only the first, so the developer sees all blockers at once.

## References
- Before any verdict, read `references/verdict.md`: inputs, ordered STOP and HUMAN-REVIEW checks, the output format.
- After an AUTO-MERGE verdict, read `references/merge-steps.md`: rebase, wait, merge, landing proof, hand-off.

## Output
```
VERDICT: HUMAN-REVIEW
Reason: base is the release branch; promotion PRs are never auto-merged
Ask: <person>, because <their domain or role>
Also: checks 12/12 green on abc1234; state CLEAN
```
A `STOP` line names the blocker and the next action: `STOP: checks 11/12 (e2e-ui red) -> fix the failure`. An `AUTO-MERGE` line lists the facts that allowed it, then continue with `references/merge-steps.md`.

Adapted from the SFIAMMER `merge-gate` skill (Plannix team plugin), generalized to the repo's vocabulary keys.
