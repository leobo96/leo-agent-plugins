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

echo "== ported guards"
fg() { jq -nc --arg c "$1" '{tool_input:{command:$c}}' | bash "$(hp leo-guard-git-footguns.sh)" >/dev/null 2>&1; echo $?; }
check "footguns blocks a blanket add of everything" "$(fg 'git add -A')" "2"
check "footguns blocks a blanket add of the cwd" "$(fg 'git -C /r add .')" "2"
check "footguns blocks git stash" "$(fg 'git stash')" "2"
check "footguns allows explicit staging" "$(fg 'git add src/a.ts src/b.ts')" "0"
check "footguns allows stash list" "$(fg 'git stash list')" "0"
lf() { jq -nc --arg f "$1" '{tool_input:{file_path:$f}}' | bash "$(hp leo-guard-lockfiles.sh)" 2>/dev/null | jq -r '.hookSpecificOutput.permissionDecision // empty'; }
check "lockfiles asks on pnpm-lock.yaml" "$(lf /r/pnpm-lock.yaml)" "ask"
check "lockfiles stays quiet elsewhere" "$(lf /r/src/a.ts)" ""
ps="$(jq -nc --arg c 'git push origin b' --arg cwd "$WORK" --arg o ' ab12cd3..ef45678  b -> b' '{tool_input:{command:$c},cwd:$cwd,tool_response:{stdout:$o}}' | bash "$(hp leo-report-push-sha.sh)" 2>/dev/null | jq -r '.hookSpecificOutput.additionalContext // ""')"
check "push-sha names the branch and the CI lookup" "$(grep -c 'Pushed b = .* gh run list --commit' <<<"$ps")" "1"
check "load-core injects the core rules" "$(bash "$(hp leo-load-core.sh)" | jq -r '.hookSpecificOutput.hookEventName')" "SessionStart"
check "core rules name no team plugin" "$(grep -c 'sfiammer' "$ROOT/rules/leo-constitution.md")" "0"
ts="$WORK/ts-core.ts"; printf '// previously this was a cast\nconst a = x as unknown as Foo;\nconst b = { k: undefined };\n' > "$ts"
tsout="$(jq -nc --arg f "$ts" '{tool_input:{file_path:$f}}' | bash "$(hp leo-check-ts-core.sh)" 2>/dev/null | jq -r '.hookSpecificOutput.additionalContext // ""')"
check "ts-core flags history in a comment" "$(grep -c 'History in a comment' <<<"$tsout")" "1"
check "ts-core flags a cast" "$(grep -c "Possible 'as' cast" <<<"$tsout")" "1"
check "ts-core flags assigning undefined" "$(grep -c 'Assigning undefined' <<<"$tsout")" "1"
