# pre-push-typecheck

**Rule:** Run the repo-root type check before push, never per-package.

**Why:** a filtered or skipped check hides sibling-package breakage until CI.

**Detection:** `grep -lE 'check|typecheck|tsc' .husky/pre-push lefthook.yml .git/hooks/pre-push 2>/dev/null`

**Kind:** config · **Mode:** ASK

**Questions:** the repo's documented root check command; husky vs lefthook vs plain hook; accept a slow hook or use CI only.

**Template:** `prereqs/templates/pre-push-typecheck/pre-push`

**Adapt:** `CHECK_COMMAND`.

**Where to place:** default `.husky/pre-push`; `lefthook.yml` or `.git/hooks/pre-push` otherwise.

**How to implement:** copy, `chmod +x`, set the command; do not weaken an existing hook, append instead.

**Usage:** `git push` runs the check first and aborts on failure.

**Verify:** run `sh .husky/pre-push` bare and read the tool's own exit report (never through a pipe or a trailing echo).
