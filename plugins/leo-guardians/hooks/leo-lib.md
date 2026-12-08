# `leo-lib.sh`

Shared library sourced by every guardian hook script. Reads repo values from the instructions file's (`AGENTS.md`, else `CLAUDE.md`) `## Orchestrator` section, then `.claude/repo-values.json`, so hooks carry no repo names — branches, tracker keys, hosts, package manager, and typecheck command all come from the repo or inert fallbacks.

Fires on nothing directly; sourced by:
- `leo-guard-worktree-rm.sh` (via `leo_skip_vendored_dup`)
- `leo-guard-force-push.sh` (via `leo_protected_branches`)

## Provided functions

- `leo_instruction_files <root>` — paths of `AGENTS.md`, `CLAUDE.md` and `.claude/CLAUDE.md` under a root, in that order, a symlinked duplicate listed once (`leo_claude_md` is an alias)
- `leo_hook_field <json> <jq path>` — value at a path of the hook input JSON, empty and exit 0 on absent or malformed input; `leo_hook_command`, `leo_hook_file_path` and `leo_hook_cwd` wrap the common paths (see `leo-guard-contract.md`)
- `leo_root` — git toplevel of cwd, else `$CLAUDE_PROJECT_DIR` / `$PWD`
- `leo_repo_value <Key> [root]` — value of `- **Key:** value` under `## Orchestrator`, else the key in `.claude/repo-values.json` (trailing `(note)` ignored)
- `leo_repo_token <Key> [root]` — first backticked token of the value, else its first word
- `leo_repo_command <Key> [root]` — first backticked token, else whole value (commands have spaces)
- `leo_repo_list <Key> [root]` — every backticked token of the value, one per line
- `leo_base_branch [root]` — Base branch key, else git-origin fallback, else `main|master|develop`
- `leo_integration_branch [root]` — Integration branch token
- `leo_release_branch [root]` — Release branch token
- `leo_protected_branches [root]` — regex alternation of long-lived branches (escaped for grep)
- `leo_tracker_tool [root]` — lower-case first word of Tracker value (empty = inert)
- `leo_tracker_key [root]` — Tracker key, else `$LEO_LINEAR_KEY`, else legacy ``team `X` ``
- `leo_linear_key [root]` — alias of `leo_tracker_key`
- `leo_pkg_manager [root]` — Package manager key, else inferred from lockfile
- `leo_typecheck_cmd [root]` — Typecheck command key, else `<pkg_mgr> run check` from root `check` script
- `leo_skip_vendored_dup "$0"` — steps aside when the repo vendors the same hooks and the plugin is enabled in personal settings (avoids double-firing)

## Repo values (instructions file `## Orchestrator`: `AGENTS.md`, else `CLAUDE.md`; then `.claude/repo-values.json`)

Base branch, Integration branch, Release branch, Tracker, Tracker key, Human-only statuses, Error monitoring, Analytics, Support inbox, Deploy host, Environments, Package manager, Typecheck command, Related-test command, Lint command, Dead-code command, Issue language, Copy language. An unset key means that category is not used here — hooks stay inert.

## Where it lives
`plugins/leo-guardians/hooks/leo-lib.sh`

## Related
- `plugins/leo-guardians/hooks/hooks.json` — hook registration
- `plugins/leo-guardians/hooks/guards/*.sh` — the guard scripts that source this file
