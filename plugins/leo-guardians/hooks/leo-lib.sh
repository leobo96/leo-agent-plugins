#!/usr/bin/env bash
# Sourced by hook scripts. Repo values come from the instructions file's (AGENTS.md, else CLAUDE.md) "## Orchestrator" section (`- **Key:** value` lines), then .claude/repo-values.json, then git, so the hooks carry no repo names.
# Keys: Base branch, Integration branch, Release branch, Tracker, Tracker key, Human-only statuses, Error monitoring, Analytics,
#       Support inbox, Deploy host, Environments, Package manager, Typecheck command, Related-test command, Lint command,
#       Dead-code command, Issue language, Copy language. An unset key means "that category is not used here": scripts stay inert.
leo_instruction_files() {
  local f seen=""
  for f in "$1/AGENTS.md" "$1/CLAUDE.md" "$1/.claude/CLAUDE.md"; do
    [ -f "$f" ] || continue
    [ -n "$seen" ] && [ "$f" -ef "$seen" ] && continue
    printf '%s\n' "$f"; seen="$f"
  done
}
leo_claude_md() { leo_instruction_files "$@"; }
# Default root: the git toplevel of the cwd (a worktree carries its own CLAUDE.md), else $CLAUDE_PROJECT_DIR.
leo_root() { git rev-parse --show-toplevel 2>/dev/null || printf '%s' "${CLAUDE_PROJECT_DIR:-$PWD}"; }
# leo_hook_field "<json>" "<jq path>": value at that path of the hook input, empty when absent or when the input is not JSON. The one place that knows the Claude Code hook input shape (see leo-guard-contract.md).
leo_hook_field() { printf '%s' "$1" | jq -r "($2) // empty" 2>/dev/null; return 0; }
leo_hook_command() { leo_hook_field "$1" '.tool_input.command'; }
leo_hook_file_path() { leo_hook_field "$1" '.tool_input.file_path'; }
leo_hook_cwd() { leo_hook_field "$1" '.cwd'; }
# leo_repo_value "<Key>" [root]: value of the `- **Key:** value` line in the "## Orchestrator" section (a trailing "(note)" on the key is ignored). A value starting with `n/a` counts as unset.
leo_repo_value() {
  local key root f v
  key=$(printf '%s' "$1" | tr '[:upper:]' '[:lower:]'); root="${2:-$(leo_root)}"
  while IFS= read -r f; do
    v=$(awk -v k="$key" '
      /^## /{ s = ($0 ~ /^## Orchestrator/); next }
      s && /^[-*] \*\*/ {
        line=$0; sub(/^[-*] \*\*/, "", line); i=index(line, ":**"); if (!i) next
        name=tolower(substr(line, 1, i-1)); sub(/ *\(.*\)$/, "", name)
        if (name == k) { val=substr(line, i+3); sub(/^ +/, "", val); print val; exit }
      }' "$f")
    [ -n "$v" ] && { printf '%s' "$v" | grep -Eiq '^n/a( |$|[-:,;.])' && return 1; printf '%s' "$v"; return 0; }
  done < <(leo_claude_md "$root")
  # Cold keys live in .claude/repo-values.json, a flat {"Key": "value"} map that is not loaded into every session.
  if [ -f "$root/.claude/repo-values.json" ] && command -v jq >/dev/null 2>&1; then
    v=$(jq -r --arg k "$key" 'to_entries[] | select((.key | ascii_downcase) == $k) | .value' "$root/.claude/repo-values.json" 2>/dev/null | head -1)
    [ -n "$v" ] && { printf '%s' "$v" | grep -Eiq '^n/a( |$|[-:,;.])' && return 1; printf '%s' "$v"; return 0; }
  fi
  return 1
}
# leo_repo_token "<Key>" [root]: first `backticked` token of the value, else its first word.
leo_repo_token() {
  local v t
  v=$(leo_repo_value "$@") || return 1
  t=$(printf '%s' "$v" | grep -Eo '`[^`]+`' | head -1 | tr -d '`')
  [ -z "$t" ] && t=$(printf '%s' "$v" | awk '{print $1}' | tr -d ',;.')
  printf '%s' "$t"
}
# leo_repo_command "<Key>" [root]: a command value: the first `backticked` token, else the whole value (commands have spaces).
leo_repo_command() {
  local v t
  v=$(leo_repo_value "$@") || return 1
  t=$(printf '%s' "$v" | grep -Eo '`[^`]+`' | head -1 | tr -d '`')
  [ -z "$t" ] && t=$(printf '%s' "$v" | sed -E 's/[.;]+ *$//')
  printf '%s' "$t"
}
# leo_repo_list "<Key>" [root]: every `backticked` token of the value, one per line.
leo_repo_list() { local v; v=$(leo_repo_value "$@") || return 1; printf '%s' "$v" | grep -Eo '`[^`]+`' | tr -d '`'; }
leo_base_branch() {
  local root="${1:-$(leo_root)}" base="" f b
  base=$(leo_repo_token "Base branch" "$root")
  if [ -z "$base" ]; then
    while IFS= read -r f; do
      base=$(grep -Eio '(PRs? targets?|base branch( is)?:?|resolved base( is)?:?)[^`]{0,12}`[A-Za-z0-9._/-]+`' "$f" | head -1 | grep -Eo '`[^`]+`' | tr -d '`')
      [ -n "$base" ] && break
    done < <(leo_claude_md "$root")
  fi
  [ -z "$base" ] && base=$(git -C "$root" symbolic-ref -q --short refs/remotes/origin/HEAD 2>/dev/null | sed 's|^origin/||')
  if [ -z "$base" ]; then
    for b in main master develop; do
      git -C "$root" rev-parse --verify -q "refs/remotes/origin/$b" >/dev/null 2>&1 && { base="$b"; break; }
    done
  fi
  printf '%s' "$base"
}
leo_integration_branch() { leo_repo_token "Integration branch" "$@"; }
leo_release_branch() { leo_repo_token "Release branch" "$@"; }
# leo_protected_branches [root]: regex alternation of long-lived branches: the repo's roles plus main/master; static fallback when no role is set.
leo_protected_branches() {
  local root="${1:-$(leo_root)}" set b out=""
  for b in "$(leo_repo_token "Base branch" "$root")" "$(leo_integration_branch "$root")" "$(leo_release_branch "$root")"; do
    [ -n "$b" ] && set=1 && out="$out|$b"
  done
  [ -z "${set:-}" ] && out="|staging|dev|develop"
  printf '%s' "main|master$out" | sed 's/[].[\*^$()+?{}\\]/\\&/g'
}
# leo_tracker_tool: lower-case first word of the Tracker value (linear, jira, github...). Empty = no tracker, tracker hooks stay inert.
leo_tracker_tool() { leo_repo_value "Tracker" "$@" | awk '{print tolower($1)}' | tr -d ',;.`'; }
# leo_tracker_key: issue-key prefix: Tracker key, else $LEO_LINEAR_KEY, else a legacy "team `X`" in CLAUDE.md.
leo_tracker_key() {
  local root="${1:-$(leo_root)}" key f
  key=$(leo_repo_token "Tracker key" "$root"); [ -z "$key" ] && key="${LEO_LINEAR_KEY:-}"
  if [ -z "$key" ]; then
    while IFS= read -r f; do
      key=$(grep -Eio 'team `[A-Z][A-Z0-9]*`' "$f" | head -1 | grep -Eo '`[^`]+`' | tr -d '`')
      [ -n "$key" ] && break
    done < <(leo_claude_md "$root")
  fi
  printf '%s' "$key"
}
leo_linear_key() { leo_tracker_key "$@"; }
# leo_pkg_manager [root]: Package manager key, else from the lockfile.
leo_pkg_manager() {
  local root="${1:-$(leo_root)}" pkg_mgr
  pkg_mgr=$(leo_repo_token "Package manager" "$root")
  if [ -z "$pkg_mgr" ]; then
    if [ -f "$root/pnpm-lock.yaml" ]; then pkg_mgr=pnpm
    elif [ -f "$root/yarn.lock" ]; then pkg_mgr=yarn
    elif [ -f "$root/bun.lockb" ] || [ -f "$root/bun.lock" ]; then pkg_mgr=bun
    elif [ -f "$root/package-lock.json" ]; then pkg_mgr=npm; fi
  fi
  printf '%s' "$pkg_mgr"
}
# leo_typecheck_cmd [root]: Typecheck command key, else "<pkg_mgr> run check" when package.json defines a root `check` script, else empty.
leo_typecheck_cmd() {
  local root="${1:-$(leo_root)}" c pkg_mgr
  c=$(leo_repo_command "Typecheck command" "$root"); [ -n "$c" ] && { printf '%s' "$c"; return 0; }
  jq -e '.scripts.check' "$root/package.json" >/dev/null 2>&1 || return 0
  pkg_mgr=$(leo_pkg_manager "$root"); printf '%s run check' "${pkg_mgr:-pnpm}"
}
# leo_skip_vendored_dup "$0": a repo that vendors the plugin wires the same hooks as the enabled plugin, so each would fire twice.
# The vendored copy (path contains /.agent-catalog/plugins/leo/) steps aside when the user has leo-guardians enabled; the plugin's own copy runs.
leo_skip_vendored_dup() {
  case "$1" in */.agent-catalog/plugins/leo/*|*/.agent-catalog/plugins/leo-core-plugin/*) ;; *) return 0 ;; esac
  jq -e '[.enabledPlugins // {} | to_entries[] | select(.key | startswith("leo-guardians@") or startswith("leo-core-plugin@")) | .value] | any' "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/settings.json" >/dev/null 2>&1 && exit 0
  return 0
}

# leo_require_jq: PreToolUse guards need jq to read the hook input; without it they would see an empty command and allow everything. Fail closed with a message instead. Not for Stop or PostToolUse hooks (exit 2 there would trap the session).
leo_require_jq() {
  command -v jq >/dev/null 2>&1 && return 0
  echo "[leo] Blocked: jq is not installed, so the guard hooks cannot read the command. Install jq (brew install jq)." >&2
  exit 2
}
# leo_cmd_norm "<command>": the command with quotes made safe to scan. A quoted word without spaces, ;&| $ or backtick (and not starting with -) loses its quotes ("main" -> main); every other quoted string is dropped, so a commit message cannot trigger a flag match. Quoted strings that span lines are not handled.
leo_cmd_norm() {
  printf '%s' "$1" | sed -E "s/\"([^\"[:space:];&|\$\`-][^\"[:space:];&|\$\`]*)\"/\1/g; s/'([^'[:space:];&|-][^'[:space:];&|]*)'/\1/g; s/\"[^\"]*\"//g; s/'[^']*'//g"
}
# leo_cmd_segments "<command>": one shell segment per line, each keeping its trailing ; & or | (a trailing & means a background job). && and || count as ;, and redirects such as 2>&1 are removed first.
leo_cmd_segments() {
  printf '%s\n' "$1" | sed -E 's/[0-9]*>&[0-9-]*//g; s/&>/>/g; s/&&/;/g; s/\|\|/;/g' | sed -E 's/([;&|])/\1\
/g'
}
