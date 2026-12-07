---
name: leo-platform-retarget-branch
description: Use when a PR is CONFLICTING and must be rebased (rebasing the lower branch of a stack silently closes the upper PR), or when a feature branch and its PR must move to another base (rebase --onto, retarget). Safe order, recovery and verification.
---

# Rebasing a PR that has another PR stacked on it

## The failure this prevents

see `references/rebase-stacked-pr-execution.md`.

## Also covers
- **Retarget a branch and its PR:** When a feature branch and its open PR must move to another base: read `references/leo-platform-retarget-branch.md`.