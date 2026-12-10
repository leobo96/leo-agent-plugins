#!/usr/bin/env bash
# Asks before destructive or mutating aws verbs (delete, terminate, put, update, attach, publish...) and Stripe live-mode/write calls (settings allow aws:* and stripe:* wholesale).
. "$(dirname "$0")/../leo-lib.sh"; leo_skip_vendored_dup "$0"; leo_require_jq
cmd=$(leo_hook_command "$(cat)")
sq="'"
flag="( +--[a-z-]+([ =](\"[^\"]*\"|${sq}[^${sq}]*${sq}|[^ ]+))?)*" # flags may be boolean or take a value
start='(^|[;&|(] *)(([A-Za-z_][A-Za-z0-9_]*=[^ ]* +)|((sudo|command|env|nohup|exec) +))*'
reason=""
if printf '%s' "$cmd" | grep -Eq "${start}aws${flag} +[a-z0-9-]+${flag} +(delete-[a-z-]+|terminate-[a-z-]+|remove-[a-z-]+|purge-[a-z-]+|put-[a-z-]+|update-[a-z-]+|batch-write-item|transact-write-items|empty-[a-z-]+|deregister-[a-z-]+|attach-[a-z-]+|detach-[a-z-]+|disable-[a-z-]+|revoke-[a-z-]+|restore-[a-z-]+|publish)"; then
  reason="[leo] Destructive/write aws call: confirm account and region (aws sts get-caller-identity) first."
elif printf '%s' "$cmd" | grep -Eq "${start}aws${flag} +s3${flag} +(rm|rb|mv)( |$)|${start}aws .*s3 +sync .*--delete"; then
  reason="[leo] Destructive aws s3 call: confirm bucket, account and region first."
elif printf '%s' "$cmd" | grep -Eq "${start}stripe( |$)" && printf '%s' "$cmd" | grep -Eq -- '--live|( |^)(post|delete) +/|stripe +[a-z_]+ +(create|update|delete|cancel|del)( |$)'; then
  reason="[leo] Stripe write or live-mode call: confirm test vs live and the target account."
fi
[ -z "$reason" ] && exit 0
jq -nc --arg r "$reason" '{hookSpecificOutput: {hookEventName: "PreToolUse", permissionDecision: "ask", permissionDecisionReason: $r}}'
exit 0
