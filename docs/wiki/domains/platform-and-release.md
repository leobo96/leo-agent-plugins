# Platform and release (leo-platform)

**TL;DR:** the release manager owns everything between "the code is reviewed" and "it runs in production": PR gates, merge verdicts, shipping, promotion between long-lived branches, back-ports, rebases and infra stage operations.

## What it does

Shipping is where small mistakes are expensive: merging on red CI, force-pushing a shared branch, forgetting a back-port. The platform role makes these steps procedures with stop conditions. It reads the repo's branch model from the vocabulary (`Base branch`, `Integration branch`, `Release branch`), so the same skills serve a repo with a staging flow and one with only `master`.

## How it is built

```mermaid
flowchart LR
  pr["PR ready"] --> hygiene["pr-hygiene-gate<br/>typecheck, lint, dead code, body"]
  hygiene --> gate{"merge-gate"}
  gate -->|AUTO-MERGE| ship["ship<br/>squash-merge, clean up"]
  gate -->|HUMAN-REVIEW / STOP| human["ask the named person"]
  ship --> backport["backport<br/>base → integration"]
  ship --> promote["promote<br/>draft promotion PR"]
```

| Skill | Use it when |
|---|---|
| `leo-platform-preflight-checks` | starting or shipping a ticket: overlapping work, stale base, cloud account, worktree ownership |
| `leo-platform-pr-hygiene-gate` | before opening or updating a PR; report only |
| `leo-platform-merge-gate` | one verdict per PR: AUTO-MERGE, HUMAN-REVIEW or STOP |
| `leo-platform-ship` | merge and clean up; needs the merge-gate verdict and QA sign-off for tier M and L |
| `leo-platform-promote` | the draft promotion PR between long-lived branches, changelog by tracker issue |
| `leo-platform-backport` | merge the base back into the integration branch after a squash, hotfix or release |
| `leo-platform-retarget-branch` | rebase a conflicting PR or move it to another base safely |
| `leo-platform-git-flow-release` | any git operation: commits, branches, worktrees, destructive commands |
| `leo-platform-persisted-schema-migration` | changing a stored shape; multi-PR migration with deploy-safe gates |
| `leo-platform-sst-stage-ops` | removing a CloudFormation export, an unbound secret, wiping a throwaway stage |
| `leo-platform-satellite-app-handoff` | a new companion web app with its own per-stage address and sign-in |

## Flows

**Ship a PR:** preflight → hygiene gate → QA (and security) sign-off → merge gate → ship → back-port → draft promotion PR → tracker updated.

**Hotfix** is owned by product ops ([Product ops](product-ops.md)) and ends with a back-port here.

## Where the code lives

*Verify against the live tree; this may be stale.*
- `plugins/leo-platform/agents/leo-platform.md`, `plugins/leo-platform/skills/` (11 skills)
- `plugins/leo-admin-commands/commands/`: `leo-ship`, `leo-promote`, `leo-backport`, `leo-retarget-branch` aliases
- `plugins/leo-guardians/hooks/guards/leo-guard-force-push.sh`, `leo-merge-ci-gate.sh`: the hook backstops
