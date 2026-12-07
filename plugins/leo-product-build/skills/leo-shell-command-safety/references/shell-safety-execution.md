# Shell safety execution

Command mechanics behind the `leo-shell-command-safety` policy. `SKILL.md` carries the rules; this file carries the exact shell invocations referenced in those rules.

## Run builds in the foreground

Builds run in the foreground. Backgrounded builds orphan compiler workers; after any kill check no worker survives (`ps aux`). Backgrounding is for CI watches, additive deploys and log tailing; tests and type checks run in the foreground.

## Redirect to a log file instead of piping a command that may prompt

```bash
> run.log 2>&1
```

then tail the file. `tail` hides the prompt, EOF takes the default, and exit 0 can mean "declined". Diagnose hangs by CPU delta, not elapsed time, and cross-check the provider side.

## Never `cd`

Never `cd` (it prompts when it leaves the working dirs): use absolute paths, `git -C` and the package manager's directory flag (for example `pnpm -C`).

## Never `pkill` or `killall`

Never `pkill` or `killall`: kill by PID or port:

```bash
kill <pid>
kill $(lsof -ti :PORT)
```

## Never read an exit code through a pipe or a trailing `echo`

Never read an exit code through a pipe or a trailing `echo`. `$?` after `A | B` is B's and after `A; echo "EXIT=$?"` is echo's, so a failing check reads green. Run the command bare, grep the log for the failure signature (`error TS`, `Failed:`, `ELIFECYCLE`), or `set -o pipefail` (`${PIPESTATUS[0]}` only on its own line).

## Back up non-git trees before a bulk rewrite

```bash
cp -R <source> <scratch>
```

keep each regex to the exact target, no tidy-up passes, diff 3 files, then delete the backup.

## Environment

### The shell is zsh

The shell is zsh: quote globs (`'**/*.ts'`) and use arrays, since unquoted variables are not word-split. macOS ships BSD sed: `-i` needs `''`, no `\\+` or `\\n` in replacements; use the Edit tool for multi-line or regex-heavy changes.

### Several worktree sessions run at once

Several worktree sessions run at once. Confirm which Storybook or dev-server port belongs to THIS worktree before measuring anything. The Playwright MCP browser may be locked by another session: start an isolated instance.

### Browser sweeps over many pages use little RAM

Browser sweeps over many pages use little RAM: one browser, sequential pages in chunks of 20-30, close after each chunk (about 8 GB at most); prefer grep on source over rendering.
