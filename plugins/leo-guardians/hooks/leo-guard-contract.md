# Guard contract

What each guard script needs from a harness, so another harness can wire the same scripts. Claude Code wires them through `hooks.json`; no other wiring exists yet and none has been tested.

## Input

Each guard reads one JSON object on stdin. Parsing is isolated in `leo-lib.sh`: `leo_hook_field <json> <jq path>`, with `leo_hook_command`, `leo_hook_file_path` and `leo_hook_cwd` on top. A guard that gets empty or malformed input exits 0 with no output (inert).

## Decision

- **allow:** exit 0, no output.
- **block:** exit 2 with the reason on stderr.
- **ask or deny:** exit 0 with JSON on stdout: `{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"ask|deny","permissionDecisionReason":"..."}}`.
- **context:** exit 0 with `{"hookSpecificOutput":{"hookEventName":"PostToolUse|SessionStart","additionalContext":"..."}}`.

## Guards

| Guard | Event | Matcher | Input fields read | Decision |
|---|---|---|---|---|
| `leo-load-core.sh` | SessionStart | none | none | context: injects the core rules and the harness mapping |
| `leo-guard-worktree-rm.sh` | PreToolUse | Bash | `tool_input.command` | block foreground `rm -rf` on a worktree path |
| `leo-guard-git-footguns.sh` | PreToolUse | Bash | `tool_input.command` | block blanket staging and stash |
| `leo-guard-prod-curl-pkill.sh` | PreToolUse | Bash | `tool_input.command` | ask for prod writes, deny `pkill` and `killall` |
| `leo-guard-test-invocation.sh` | PreToolUse | Bash | `tool_input.command` | block watch-mode test runs |
| `leo-guard-force-push.sh` | PreToolUse | Bash | `tool_input.command`, `cwd` | block force-push and delete of long-lived branches, and `--no-verify` |
| `leo-guard-aws-stripe-destructive.sh` | PreToolUse | Bash | `tool_input.command` | ask before destructive cloud and payment calls |
| `leo-merge-ci-gate.sh` | PreToolUse | Bash | `tool_input.command` | deny merge while CI is pending or failing |
| `leo-guard-lockfiles.sh` | PreToolUse | Edit, Write | `tool_input.file_path` | ask before lockfile or migration edits |
| `leo-guard-new-suppression.sh` | PostToolUse | Write, Edit | `tool_input.file_path` | context: warn on a new lint, type or test suppression |
| `leo-report-push-sha.sh` | PostToolUse | Bash | `tool_input.command`, `cwd`, `tool_response` | context: report the pushed SHA |
| `leo-require-ask-user-question.sh` | Stop | none | `stop_hook_active`, `transcript_path` | block once when the turn ends on a prose question; Claude Code transcript format only |
