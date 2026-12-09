
1. `pwd` and `git rev-parse HEAD` — use absolute paths from here on.
2. Resolve the run by SHA, never bare `gh run list`: `gh run list --commit <sha> --json databaseId,name,status`. If empty, say CI has not started (when the repo's `CI skips drafts` is yes, drafts skip the PR gate; mark the PR ready if CI is needed) and stop.
3. For each run, start `gh run watch <databaseId> --exit-status --interval <s>` in the background (`run_in_background`), never in the foreground. `--interval 60` for PR Checks and other short workflows, `--interval 120` for Pre-promotion, post-master E2E and similar long runs. Never poll with repeated no-op calls; you are notified on exit.
4. Use the CI wait (the `leo-platform` module (git-flow-release), which also applies `CI wait policy`): propose ONE concrete task, one line with a time estimate.
5. On completion, report per run: pass/fail and the first failing job from the log (grep `error TS`, `Failed:`, `ELIFECYCLE`).
