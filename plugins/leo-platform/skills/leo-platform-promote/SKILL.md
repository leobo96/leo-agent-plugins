---
name: leo-platform-promote
description: Use when opening or updating a promotion draft PR between long-lived branches (changelog by tracker issue), or verifying a release deploy. Needs a `Release branch` or `Integration branch`.
argument-hint: '[integration | merged]   (default: base to release)'
---

# Promotion PR

Roles come from the repo's vocabulary (the `leo-constitution` module (repo-concepts)). `$ARGUMENTS` empty: **Open/update** with `BASE=<Release branch>`, `HEAD=<Base branch>`. `integration`: **Open/update** with `BASE=<Base branch>`, `HEAD=<Integration branch>`. `merged`: **After merge** (release promotions only). Anything else, or a missing role: ask which is meant.

Hard limits, whichever mode runs:
- Never `gh pr ready`, never watch the promotion's checks, and never merge it. A release merge triggers a deploy, and its timing is the developer's call (the same holds for integration to base).
- Never change a tracker issue's status and never propose it when the repo's `Human-only statuses` lists it.

## Open/update

`<BASE>`/`<HEAD>` are the pair chosen above (`$ARGUMENTS` empty: `BASE=<Release branch>`, `HEAD=<Base branch>`; `integration`: `BASE=<Base branch>`, `HEAD=<Integration branch>`). For `integration`, the post-deploy sections below are omitted and the PR title is the `HEAD` branch name. see `references/promote-execution.md`.

## After merge

see `references/promote-execution.md`.

The back-port of the base into the integration branch is its own skill: `leo-platform-backport`.

After merge: canary rules and reverting a landed merge: `references/canary-and-revert.md`.
