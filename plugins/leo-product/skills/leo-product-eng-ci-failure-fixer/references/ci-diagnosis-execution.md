# CI diagnosis execution

The mechanics behind the `leo-product-eng-ci-failure-fixer` policy. `SKILL.md` says what must be true; this file
says how to get there. Every command runs from the repo root.

The script lives next to this reference, so its path is `scripts/leo-ci-failures.py`
relative to this skill's folder. Both harnesses expose that folder: Claude Code shows the
skill's file path when the skill loads, Hermes reports the skill directory in the
`skill_view` result. Run it as `python3 <skill dir>/scripts/leo-ci-failures.py`.

## 0. Second pass for a pushed commit

1. Wait for the runs on the SHA with one background watch (a single `gh run watch` or one
   Monitor, never a polling loop): `gh run watch <run-id> --exit-status` with
   `run_in_background` (or one Monitor), and keep working.
   `gh run list --commit <sha>` can be empty for ~2 minutes after a push; the script below
   uses the check-runs API, which sees the runs at once.
2. When the runs finish, read the pushed commit's results with `gh run view <id>
   --log-failed`; compare them to the base branch's latest run by hand (default: the
   Orchestrator section's `Base branch`, or its `Integration branch` for a commit there).
3. For every failed job (UI specs, lint, types, units, bundle, API regression), list the
   failing check runs and compare against that base run.
4. Fix only the new failures, with the steps below.

## 1. Get the failing jobs by SHA

```bash
python3 <skill dir>/scripts/leo-ci-failures.py --sha "$(git rev-parse HEAD)"
```

It prints one failing job per line: `<job name>\t<job id>\t<url>`. The job id is what
`gh run view --log-failed --job` needs. Other modes:

```bash
python3 <skill dir>/scripts/leo-ci-failures.py --pr 123          # a pull request's head commit
python3 <skill dir>/scripts/leo-ci-failures.py --run 987654321   # one workflow run
python3 <skill dir>/scripts/leo-ci-failures.py --json            # the same records as JSON
```

For a run URL (`…/actions/runs/<id>`), pass the id after `--run`. The script resolves the
repository itself; `--repo OWNER/REPO` overrides it. It exits 0 when the query succeeded
(even with no failures) and 1 on error, so a failure is never silently read as "green".

Read a failing job's log with the id from the first column:

```bash
gh run view <run-id> --log-failed --job <job-id> | tail -200
```

## 2. Fan out: one read-only subagent per failing shard

Spawn all failing shards in parallel, in a single message, one subagent per shard. How many
run at once follows the user's Agent budget choice (the orchestrator's question); without
one, run at most 4 and ask before more. Subagents are read-only analysts and never touch
the working tree; only the coordinator (step 3) edits files.

Each subagent gets:
- the shard's failed-job log (`gh run view --log-failed --job <id>`)
- `git log --oneline -20 -- <paths the shard covers>` plus `git show` for the commits that
  look relevant (recently merged PRs are the #1 cause of a stale test or a floated
  dependency)
- this mandate, verbatim:

> Root-cause this failing shard. Check, in order: (1) stale test — did a schema/type/component contract change, leaving this test asserting the old shape? (2) lint/format-only — note it. (3) stale UI/e2e spec — a UI PR merged without updating the UI specs; diff the recently merged PRs' source changes against this spec's assumptions (removed fields, new gates, new buttons breaking substring locators). (4) type error. (5) genuine logic regression. (6) deps PR — lockfile/package.json changed; check for a floated caret range or a playwright-version/container-tag mismatch.
>
> Classify the red as regression, outdated, flaky or unclear (per the repo's own test rules). Produce a minimal fix as a **unified diff** (do not edit files) plus a **one-line explanation** of the root cause. You are forbidden from running any build, test or Playwright spec, local or otherwise: reason from the log and the diffs you are given. For a failing UI spec, end with "rerun proposed: <specs or context>" instead of running it.

## 3. Coordinator: merge, resolve overlaps

1. Apply each diff. If two shards touch the same file or region, resolve by hand: prefer the
   more targeted change, re-read the file to confirm both root causes are addressed.
2. `git diff --stat`: confirm only in-scope files changed.

## 4. Verify: targeted only

Run the locally allowed commands from `SKILL.md` for each shard, one after another. If a
shard has no locally runnable equivalent (some UI walks cannot reproduce locally even in
dev mode), skip local verification for it and say so in the output table: CI is the check.
Collect the "rerun proposed" lines for the orchestrator.

## 5. Push and let CI verify

```bash
git add <in-scope paths>       # explicit paths only, never -A/-u
git commit -m "fix(ci): <what was actually wrong, per shard>"
git push
```

- Push to the branch the failure is on. Do not stop and ask because UI specs have not run
  locally (with the default `CI wait policy`, they are advisory and run after the push). On
  a shared branch a direct push must be green locally first (`leo-platform-git-flow-release`).
- Then run step 0 for the new SHA.
