# sourced by tests/run.sh; uses its helpers and variables
echo "== git and workflow guards"
guard() { jq -nc --arg c "$2" '{tool_input:{command:$c}}' | bash "$(hp "$1")" >/dev/null 2>&1; echo $?; }
check "blocks foreground rm -rf on a worktree" "$(guard leo-guard-worktree-rm.sh 'rm -rf /r/.claude/worktrees/x')" "2"
check "allows background rm -rf on a worktree" "$(guard leo-guard-worktree-rm.sh 'rm -rf /r/.claude/worktrees/x >/dev/null 2>&1 &')" "0"
check "allows rm -rf elsewhere" "$(guard leo-guard-worktree-rm.sh 'rm -rf /tmp/x')" "0"
jq -e '.hooks.PreToolUse and .hooks.Stop' "$ROOT/hooks/hooks.json" >/dev/null && ok || bad "hooks.json should register the guards"
for hook in leo-guard-force-push leo-guard-aws-stripe-destructive leo-guard-prod-curl-pkill leo-guard-test-invocation leo-merge-ci-gate; do
  grep -q "$hook\." "$ROOT/hooks/hooks.json" && ok || bad "hooks.json should register $hook"
done
for hook in leo-guard-force-push leo-guard-aws-stripe-destructive leo-guard-prod-curl-pkill leo-guard-test-invocation; do
  [[ -f "$(hp "$hook.sh")" ]] && ok || bad "$hook.sh should ship in the plugin"
  grep -q "$hook" "$ROOT/hooks/hooks.json" && ok || bad "hooks.json should register $hook"
done
jq -e '.hooks.SessionStart' "$ROOT/hooks/hooks.json" >/dev/null && ok || bad "hooks.json should register session hooks"
while read -r hookcmd; do
  hookfile="$(printf '%s' "$hookcmd" | sed -nE 's|.*CLAUDE_PLUGIN_ROOT}/([^" ]+).*|\1|p')"
  [[ -n "$hookfile" && -f "$ROOT/$hookfile" ]] && ok || bad "hooks.json command does not resolve to a script: $hookcmd"
done < <(jq -r '.. | .command? // empty' "$ROOT/hooks/hooks.json")
