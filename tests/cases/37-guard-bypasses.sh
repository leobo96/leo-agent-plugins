# sourced by tests/run.sh; uses its helpers and variables
# Regression cases from the adversarial review: forms that used to slip past a guard, and messages that used to trip one.
echo "== guard bypasses"
BYP="$(mktemp -d)"; git -C "$BYP" init -q -b main
brc() { jq -nc --arg c "$2" --arg d "$BYP" '{tool_input:{command:$c},cwd:$d}' | bash "$(hp "$1")" >/dev/null 2>&1; echo $?; }
bdec() { jq -nc --arg c "$2" --arg d "$BYP" '{tool_input:{command:$c},cwd:$d}' | bash "$(hp "$1")" 2>/dev/null | jq -r '.hookSpecificOutput.permissionDecision // ""'; }
FP=leo-guard-force-push.sh
check "force-push guard blocks a double-quoted target" "$(brc $FP 'git push --force origin "main"')" "2"
check "force-push guard blocks a single-quoted target" "$(brc $FP "git push --force origin 'main'")" "2"
check "force-push guard blocks a quoted +refspec" "$(brc $FP 'git push origin "+main"')" "2"
check "force-push guard blocks --mirror" "$(brc $FP 'git push --mirror origin')" "2"
check "force-push guard blocks a push inside bash -c" "$(brc $FP 'bash -c "git push -f origin main"')" "2"
check "force-push guard blocks --git-dir before push" "$(brc $FP 'git --git-dir=.git push -f origin main')" "2"
check "force-push guard asks when the target is a variable" "$(bdec $FP 'git push -f origin $b')" "ask"
check "force-push guard asks when the target is a substitution" "$(bdec $FP 'git push --force origin $(echo main)')" "ask"
check "force-push guard allows a commit message that mentions -n" "$(brc $FP 'git commit -m "handle -n flag"')" "0"
check "force-push guard allows a force-push to a feature branch" "$(brc $FP 'git push origin feature --force')" "0"
FG=leo-guard-git-footguns.sh
for c in 'git add ./' 'git add "."' 'git add *' 'git add :/' 'git add -Av' 'git -c a=b add -A' 'git add -- .'; do
  check "footguns guard blocks: $c" "$(brc $FG "$c")" "2"
done
check "footguns guard allows an explicit path" "$(brc $FG 'git add src/a.ts')" "0"
check "footguns guard allows a nested dot path" "$(brc $FG 'git add src/.')" "0"
check "footguns guard ignores git stash inside a commit message" "$(brc $FG 'git commit -m "git stash notes"')" "0"
check "footguns guard still blocks git stash" "$(brc $FG 'git stash')" "2"
WR=leo-guard-worktree-rm.sh
check "worktree-rm guard blocks long flags" "$(brc $WR 'rm --recursive --force .claude/worktrees/x')" "2"
check "worktree-rm guard blocks find -delete" "$(brc $WR 'find .claude/worktrees -delete')" "2"
check "worktree-rm guard blocks a foreground rm chained before a background job" "$(brc $WR 'rm -rf .claude/worktrees/x && echo hi &')" "2"
check "worktree-rm guard allows the background form" "$(brc $WR 'rm -rf .claude/worktrees/x >/dev/null 2>&1 &')" "0"
AW=leo-guard-aws-stripe-destructive.sh
for c in 'aws iam attach-role-policy --role-name x' 'aws lambda update-function-code --function-name f' 'aws dynamodb transact-write-items --transact-items x' 'aws ssm put-parameter --name x' 'aws sns publish --topic-arn x' 'AWS_PROFILE=p aws dynamodb delete-table --table-name t' 'sudo aws s3 rm s3://b'; do
  check "aws guard asks: $c" "$(bdec $AW "$c")" "ask"
done
check "aws guard allows a scan" "$(bdec $AW 'aws dynamodb scan --table-name t')" ""
PK=leo-guard-prod-curl-pkill.sh
check "pkill guard denies sudo pkill" "$(bdec $PK 'sudo pkill node')" "deny"
check "pkill guard denies a full-path pkill" "$(bdec $PK '/usr/bin/pkill node')" "deny"
# A repo path with spaces must still resolve the Orchestrator keys.
SPACED="$(mktemp -d)/my repos/x"; mkdir -p "$SPACED"; git -C "$SPACED" init -q
printf '# Repo\n\n## Orchestrator\n- **Base branch:** release-x\n' > "$SPACED/CLAUDE.md"
check "repo values resolve in a path with spaces" "$(. "$HOOKS/leo-lib.sh"; leo_repo_token 'Base branch' "$SPACED")" "release-x"
# Without jq the PreToolUse guards fail closed; Stop and PostToolUse hooks do not.
NOJQ="$(mktemp -d)"; ln -s "$(command -v bash)" "$NOJQ/bash"; ln -s "$(command -v dirname)" "$NOJQ/dirname"; ln -s "$(command -v cat)" "$NOJQ/cat"
check "force-push guard blocks when jq is missing" "$(echo '{}' | PATH="$NOJQ" bash "$(hp $FP)" >/dev/null 2>&1; echo $?)" "2"

check "worktree-rm guard blocks a quoted worktree path" "$(brc leo-guard-worktree-rm.sh 'rm -rf "$HOME/x/.claude/worktrees/x"')" "2"
check "worktree-rm guard blocks cd into worktrees then rm" "$(brc leo-guard-worktree-rm.sh 'cd .claude/worktrees && rm -rf x')" "2"
rm -rf "$BYP" "$NOJQ"
