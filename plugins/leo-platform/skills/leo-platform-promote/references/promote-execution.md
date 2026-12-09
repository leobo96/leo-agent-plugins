# Promotion execution

Command mechanics behind the `leo-platform-promote` policy. `SKILL.md` carries the guard rails, modes and output format; this file carries the exact shell invocations.

## Open/update

`<BASE>`/`<HEAD>` are the pair chosen above (`$ARGUMENTS` empty: `BASE=<Release branch>`, `HEAD=<Base branch>`; `integration`: `BASE=<Base branch>`, `HEAD=<Integration branch>`). For `integration`, the post-deploy sections below are omitted and the PR title is the `HEAD` branch name.

### Step 1 — Commits since base
```bash
git fetch origin
git log --no-merges --format='%h %s' origin/<BASE>..origin/<HEAD>
```
Empty: report `nothing to promote` and stop.

### Step 2 — Tracker IDs per commit PR
For each commit's PR (`#NNNN` in the subject):
```bash
gh pr view <n> --json title,body,headRefName
```
Collect its tracker IDs (the repo's `Tracker key` pattern in title, branch or body) and, when `Error monitoring` is set, its issue IDs from `Fixes <ID>` lines or issue URLs.

### Step 3 — Write the body
- `Promotes <HEAD> to <BASE> (N commits)`.
- One `### <KEY-123> <issue title>` section per tracker ID, listing its PRs as `#<pr> <title>`; read the title from the tracker.
- PRs with no tracker ID: ask ONE PR AT A TIME with ask-user (up to 4 PRs per call) which tracker project it belongs to, options being the 2-3 likeliest active projects (recommended first) plus "No tracker issue". Then create one issue per chosen project (status untouched, PR links in the description) and file those PRs under it. "No tracker issue" PRs stay under `### No tracker issue`.
- `### Risk / post-deploy`: migrations, backend paths (a deploy follows), env or secrets, manual steps any PR carries.
- `### To resolve after deploy`: the collected error-monitoring IDs, if any.
- End with the attribution line for PR bodies given in the session's system-reminder.

### Step 4 — Create or update the PR
```bash
gh pr list --base <BASE> --head <HEAD> --state open --json number,isDraft,url
```
- none: `gh pr create --draft --base <BASE> --head <HEAD> --title "<title>" --body "<body>"`
- one: `gh pr edit <n> --body "<body>"` and keep its draft or ready state.

### Step 5 — Report
Report `promotion #<n> (draft|ready, N commits, M tracker issues)` with the URL, then stop.

## After merge

### Step 1 — Find the latest promotion merge
```bash
gh pr list --base <Release branch> --head <Base branch> --state merged --limit 1 --json number,mergeCommit,body
```
When it merged more than 24h ago, ask which promotion is meant.

### Step 2 — Backend deploy
**Backend:** when the promotion touched the repo's `Backend paths`, block on:
```bash
gh run watch <id> --exit-status --interval 120
```
Run it in the background (`run_in_background`), every 2 minutes; the deploy run is a long workflow.
for the deploy run named in `Release deploy checks` (the run carries the PR head SHA, not the merge SHA). No backend paths changed: no run is expected; say so. Key unset: say the check was skipped.

### Step 3 — Frontend deploy
**Frontend:** follow the frontend check in `Release deploy checks` for the merge SHA until it reaches success. Key unset: say the check was skipped.

### Step 4 — Error monitoring
Only once steps 2 and 3 are green, set each ID from the PR body's list to resolved through the `Error monitoring` tool. Skip any issue with new events after the deploy time and report it as still firing.

### Step 5 — Report
Report the deploy status per side and the issues resolved or skipped, with IDs. A failed deploy stops before step 4; report the failing job and log line.

## Rollout and rollback (every release PR body)
- **Rollback:** one line naming how to undo it (revert the promotion merge, redeploy the previous run, flag off) and what it cannot undo (a data migration, a sent email). A release touching stored shapes follows `leo-platform-persisted-schema-migration`.
- **Flags:** a flag introduced by the release has an owner, a removal condition and a cleanup issue. Do not leave a flag with no exit.
- **Thresholds:** for a gradual or flag-gated rollout, state before the rollout the numbers that advance it, hold it or roll it back (for example error rate versus baseline, a failing journey). With no numbers agreed, say so in the PR.
- **First hour:** after a green deploy, check error monitoring for new issues since the deploy time and the key journeys once, then report.

## The back-port
The back-port of the base into the integration branch is its own skill: `leo-platform-backport`.
