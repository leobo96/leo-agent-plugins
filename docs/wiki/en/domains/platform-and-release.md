# Platform and release

The release manager owns everything between "the code is reviewed" and "it runs in production": PR gates, merge verdicts, shipping, promotion between long-lived branches, back-ports, rebases and stage operations.

## What it does

Shipping is where small mistakes are expensive: merging on red CI, force-pushing a shared branch, forgetting a back-port. The platform role turns these steps into procedures with stop conditions. It reads the repo's branch model from the vocabulary (the base, integration and release branches), so the same skills serve a repo with a staging flow and one with only `master`.

## How it is built

```mermaid
flowchart TD
  pr["PR ready"] --> hygiene["Hygiene gate"]
  hygiene --> gate{"Merge gate"}
  gate -->|auto-merge| ship["Ship: squash-merge, clean up"]
  gate -->|human review or stop| human["Ask the named person"]
  ship --> backport["Back-port to integration"]
  ship --> promote["Draft promotion PR"]
```

The platform plugin has twelve skills, each named `leo-platform-` plus the job:

| Job | Use it when |
|---|---|
| Preflight checks | Starting or shipping a ticket: overlapping work, a stale base, the cloud account, worktree ownership |
| PR hygiene gate | Before opening or updating a PR; it reports and fixes nothing |
| Merge gate | A PR needs one verdict: auto-merge, human review or stop |
| Hotfix | Fix production outside the normal flow |
| Ship | Merging and cleaning up; tiers M and L need the merge-gate verdict and QA sign-off |
| Promote | Opening the draft promotion PR between long-lived branches, with a changelog by tracker issue |
| Backport | Merging the base back into the integration branch after a squash, hotfix or release |
| Retarget branch | Rebasing a conflicting PR, or moving it to another base safely |
| Git flow release | Any git operation: commits, branches, worktrees, destructive commands |
| Persisted schema migration | Changing a stored shape, as a multi-PR migration with deploy-safe gates |
| SST stage ops | Removing a CloudFormation export or an unbound secret, or wiping a throwaway stage |
| Satellite app linking | A new companion web app with its own address and sign-in per stage |

## Flows

### Shipping a PR
1. Preflight checks, then the hygiene gate.
2. QA sign-off, and security sign-off when relevant. Platform does not know the sign-off skills: the manager names them in the brief.
3. The merge gate gives its verdict, and ship merges.
4. Back-port, open the draft promotion PR, update the tracker.

### Hotfixes
Product ops owns hotfixes ([Product ops](product-ops.md)); each one ends with a back-port here.

## Where the code lives

*Verify against the live tree; this may be stale.*

- `plugins/leo-platform/agents/leo-platform.md` and `plugins/leo-platform/skills/`: the agent and its skills
- `plugins/leo-admin/commands/`: the ship, promote, backport and retarget slash commands
- `plugins/leo-guardians/hooks/guards/leo-guard-force-push.sh` and `leo-merge-ci-gate.sh`: the hook backstops
