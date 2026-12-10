# sourced by tests/run.sh; uses its helpers and variables
echo "== shared hook scripts"
NOVALUES="$(mktemp -d)"; git -C "$NOVALUES" init -q   # a repo with no Base branch: the default protected set applies, whatever this repo declares
cmdin() { jq -nc --arg c "$1" '{tool_input:{command:$c}}'; }
runs() { cmdin "$2" | bash "$(hp "$1")" 2>/dev/null; }
rc() { cmdin "$2" | bash "$(hp "$1")" >/dev/null 2>&1; echo $?; }
decision() { cmdin "$2" | bash "$(hp "$1")" 2>/dev/null | jq -r '.hookSpecificOutput.permissionDecision // ""'; }
check "force-push guard blocks a force-push to staging" "$(cd "$NOVALUES" && rc leo-guard-force-push.sh 'git push --force origin staging')" "2"
check "force-push guard blocks --no-verify" "$(rc leo-guard-force-push.sh 'git push --no-verify origin x')" "2"
check "force-push guard allows a plain push" "$(rc leo-guard-force-push.sh 'git push origin feat/x')" "0"
check "force-push guard allows a force-push to a feature branch" "$(rc leo-guard-force-push.sh 'git push --force-with-lease origin feat/x')" "0"
FPREPO="$(mktemp -d)"; git -C "$FPREPO" init -q -b staging; git -C "$FPREPO" -c user.email=t@t -c user.name=t commit -q --allow-empty -m i
rcd() { jq -nc --arg c "$2" --arg d "$3" '{tool_input:{command:$c},cwd:$d}' | bash "$(hp "$1")" >/dev/null 2>&1; echo $?; }
check "force-push guard blocks a refspec-less force-push on staging" "$(rcd leo-guard-force-push.sh 'git push --force' "$FPREPO")" "2"
check "force-push guard blocks a remote-only force-push on staging" "$(rcd leo-guard-force-push.sh 'git push -f origin' "$FPREPO")" "2"
check "force-push guard blocks pushing HEAD with a lease from staging" "$(rcd leo-guard-force-push.sh 'git push --force-with-lease origin HEAD' "$FPREPO")" "2"
check "force-push guard blocks a branch delete via :staging" "$(cd "$NOVALUES" && rc leo-guard-force-push.sh 'git push origin :staging')" "2"
check "force-push guard blocks git -c k=v push --force to staging" "$(cd "$NOVALUES" && rc leo-guard-force-push.sh 'git -c k=v push --force origin staging')" "2"
check "force-push guard blocks commit -n" "$(rc leo-guard-force-push.sh 'git commit -n -m x')" "2"
check "force-push guard allows commit -am" "$(rc leo-guard-force-push.sh 'git commit -am x')" "0"
git -C "$FPREPO" checkout -q -b feat/x
check "force-push guard allows a refspec-less force-push on a feature branch" "$(rcd leo-guard-force-push.sh 'git push --force' "$FPREPO")" "0"
check "force-push guard allows a dry-run push of staging" "$(rc leo-guard-force-push.sh 'git push -n origin staging')" "0"
mkdir -p "$FPREPO/.claude"; printf '{"Base branch":"n/a - not used","Integration branch":"N/A","Release branch":"n/a"}\n' > "$FPREPO/.claude/repo-values.json"
check "force-push guard keeps the fallback when branch keys are n/a in repo-values.json" "$(rcd leo-guard-force-push.sh 'git push --force origin staging' "$FPREPO")" "2"
printf '# Repo\n\n## Orchestrator\n- **Base branch:** n/a - not used\n' > "$FPREPO/CLAUDE.md"
check "force-push guard keeps the fallback when a branch key is n/a in CLAUDE.md" "$(rcd leo-guard-force-push.sh 'git push --force origin staging' "$FPREPO")" "2"
rm -rf "$FPREPO"
pw="playwright"
check "test-invocation guard blocks watch-mode test-ct" "$(rc leo-guard-test-invocation.sh 'pnpm test-ct')" "2"
check "test-invocation guard allows Playwright with one worker" "$(rc leo-guard-test-invocation.sh "pnpm exec $pw test --workers=1 a.spec.ts")" "0"
check "test-invocation guard allows vitest run" "$(rc leo-guard-test-invocation.sh 'pnpm exec vitest run --project=component a.ct.test.tsx')" "0"
check "aws-stripe guard asks on a destructive aws verb" "$(decision leo-guard-aws-stripe-destructive.sh 'aws dynamodb delete-table --table-name t')" "ask"
check "aws-stripe guard asks with a boolean global flag before the service" "$(decision leo-guard-aws-stripe-destructive.sh 'aws --no-cli-pager dynamodb delete-table --table-name t')" "ask"
check "aws-stripe guard asks with a flag after the service" "$(decision leo-guard-aws-stripe-destructive.sh 'aws dynamodb --profile x delete-table --table-name t')" "ask"
check "aws-stripe guard allows a read with global flags" "$(runs leo-guard-aws-stripe-destructive.sh 'aws --no-cli-pager dynamodb --profile x scan --table-name t')" ""
check "aws-stripe guard asks on s3 rm with a flag after the service" "$(decision leo-guard-aws-stripe-destructive.sh 'aws s3 --profile x rm s3://b/k')" "ask"
check "aws-stripe guard asks on a Stripe live call" "$(decision leo-guard-aws-stripe-destructive.sh 'stripe customers create --live')" "ask"
check "aws-stripe guard allows a read-only aws call" "$(runs leo-guard-aws-stripe-destructive.sh 'aws sts get-caller-identity')" ""
export LEO_PROD_HOST_PATTERN='(api|app)\.plannix\.co'
check "prod-curl-pkill guard asks on a prod write" "$(decision leo-guard-prod-curl-pkill.sh 'curl -X POST https://api.plannix.co/x')" "ask"
check "prod-curl-pkill guard denies pkill" "$(decision leo-guard-prod-curl-pkill.sh 'pkill node')" "deny"
check "prod-curl-pkill guard allows a prod GET" "$(runs leo-guard-prod-curl-pkill.sh 'curl https://api.plannix.co/x')" ""
ORCH="$WORK/orch"; mkdir -p "$ORCH"; git -C "$ORCH" init -q -b main
cat > "$ORCH/CLAUDE.md" <<'MD'
## Orchestrator
- **Base branch:** `trunk`
- **Integration branch:** `next`
- **Release branch:** `stable`
- **Tracker:** Linear, team `ABC`.
- **Human-only statuses:** `Shipped / Closed`, `Done`
- **Copy language:** Italian
- **Typecheck command:** `make types`
MD
FAKEBIN="$WORK/fakebin"; mkdir -p "$FAKEBIN"
printf '#!/usr/bin/env bash\necho "build fail 1m"\nexit 1\n' > "$FAKEBIN/gh"; chmod +x "$FAKEBIN/gh"
gate_pr() { cmdin "$1" | PATH="$FAKEBIN:$PATH" bash "$HOOKS/guards/leo-merge-ci-gate.sh" | jq -r '.hookSpecificOutput.permissionDecision // ""'; }
check "merge gate denies a merge with failing checks" "$(gate_pr 'gh pr merge 1 --squash')" "deny"
check "merge gate turns skip-ci-gate into a question for the developer" "$(gate_pr 'gh pr merge 1 --squash # skip-ci-gate')" "ask"
check "merge gate ignores other commands" "$(gate_pr 'gh pr view 1')" ""
printf '#!/usr/bin/env bash\nprintf "%%s\n" "$*" > "%s/args"\necho "build fail 1m"\nexit 1\n' "$WORK" > "$FAKEBIN/gh"
gate_args() { gate_pr "$1" >/dev/null; cat "$WORK/args"; }
check "merge gate finds the PR number after flags" "$(gate_args 'gh pr merge --squash 123')" "pr checks 123"
check "merge gate finds the PR number after a value flag" "$(gate_args 'gh pr merge --squash --body "fix: a b" 123 --delete-branch')" "pr checks 123"
check "merge gate finds the PR number after -b with an unquoted value" "$(gate_args 'gh pr merge -b msg 456')" "pr checks 456"
check "merge gate passes -R after the number" "$(gate_args 'gh pr merge --squash 123 -R org/repo')" "pr checks 123 -R org/repo"
check "merge gate uses the current branch without a selector" "$(gate_args 'gh pr merge --squash')" "pr checks"
check "merge gate stops the selector at a chained command" "$(gate_args 'gh pr merge --squash && git pull origin main')" "pr checks"
printf '#!/usr/bin/env bash\nexit 0\n' > "$FAKEBIN/gh"
check "merge gate allows a merge with green checks" "$(gate_pr 'gh pr merge 1 --squash')" ""
for hook in leo-guard-force-push leo-guard-aws-stripe-destructive leo-guard-prod-curl-pkill leo-guard-test-invocation leo-merge-ci-gate; do
  grep -q "$hook\." "$HOOKS/hooks.settings.json" && ok || bad "hooks.settings.json should register $hook"
done
for hook in leo-guard-force-push leo-guard-aws-stripe-destructive leo-guard-prod-curl-pkill leo-guard-test-invocation; do
  [[ -f "$(hp "$hook.sh")" ]] && ok || bad "$hook.sh should ship in the plugin"
  grep -q "$hook" "$HOOKS/hooks.settings.json" && ok || bad "hooks.settings.json should register $hook"
done
jq -e '.hooks.SessionStart' "$HOOKS/hooks.settings.json" >/dev/null && ok || bad "hooks.settings.json should register session hooks"
while read -r hookcmd; do
  hookfile="$(printf '%s' "$hookcmd" | sed -nE 's|.*LEO_HOOKS_DIR}/([^" ]+).*|'"$HOOKS"'/\1|p; s|.*LEO_SETUP_DIR}/([^" ]+).*|'"$SRC"'/scripts/setup/\1|p')"
  [[ -n "$hookfile" && -f "$hookfile" ]] && ok || bad "hooks.settings.json command does not resolve to a script: $hookcmd"
done < <(jq -r '.. | .command? // empty' "$HOOKS/hooks.settings.json")
