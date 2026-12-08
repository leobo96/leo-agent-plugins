# sourced by tests/run.sh; uses its helpers and variables
echo "== hook seam (input parsing helper and contract doc)"
CONTRACT="$ROOT/hooks/leo-guard-contract.md"
wired=$(jq -r '.. | .command? // empty' "$ROOT/hooks/hooks.json" | grep -o 'guards/[A-Za-z0-9._-]*\.sh' | sed 's|guards/||' | sort -u)
documented=$(grep -oE '^\| `leo-[a-z-]+\.sh' "$CONTRACT" 2>/dev/null | grep -oE 'leo-[a-z-]+\.sh' | sort -u)
check "every wired guard is in the contract doc and nothing else is" "$(diff <(printf '%s\n' "$wired") <(printf '%s\n' "$documented") | tr '\n' ' ')" ""

HF() { (. "$ROOT/hooks/leo-lib.sh" && "$@"); }
check "leo_hook_command reads tool_input.command" "$(HF leo_hook_command '{"tool_input":{"command":"ls -la"}}')" "ls -la"
check "leo_hook_field reads a nested path" "$(HF leo_hook_field '{"cwd":"/work"}' '.cwd')" "/work"
check "leo_hook_field on malformed input is empty" "$(HF leo_hook_field 'not json' '.cwd')" ""
check "leo_hook_field on empty input is empty" "$(HF leo_hook_field '' '.cwd')" ""
check "leo_hook_field on malformed input exits 0" "$(HF leo_hook_field 'not json' '.cwd' >/dev/null; echo $?)" "0"

for guard in leo-guard-worktree-rm leo-guard-git-footguns leo-guard-prod-curl-pkill leo-guard-test-invocation leo-guard-force-push leo-guard-aws-stripe-destructive leo-merge-ci-gate leo-guard-lockfiles leo-guard-new-suppression leo-report-push-sha; do
  for payload in '' 'not json'; do
    out=$(printf '%s' "$payload" | (cd "$WORK" && bash "$ROOT/hooks/guards/$guard.sh" 2>/dev/null)); code=$?
    check "$guard stays inert on payload '${payload:-<empty>}'" "$code:$out" "0:"
  done
done
