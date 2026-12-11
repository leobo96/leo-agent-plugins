#!/usr/bin/env bash
# Usage: LD_PROJECT=<project> LD_ENV=<environment> ld-flag-set.sh <flag-key> <value>
# Write. Turns targeting on and serves the variation whose value equals <value> to everybody. Prints the flag before and after.
set -euo pipefail
: "${LD_PROJECT:?set LD_PROJECT}" "${LD_ENV:?set LD_ENV}"
[ $# -eq 2 ] || { echo "usage: $0 <flag-key> <value>" >&2; exit 2; }
here="$(dirname "$0")"
before=$("$here/ld-flag-get.sh" "$1")
echo "before:"; echo "$before"
id=$(echo "$before" | jq -r --argjson v "$2" '[.variations[] | select(.value == $v)] | if length == 1 then .[0].id else empty end')
[ -n "$id" ] || { echo "no single variation has the value $2" >&2; exit 1; }
rel=""
if [ "$(echo "$before" | jq -r '.environment.fallthrough.rollout.experimentAllocation.type // empty')" = "progressiveRollout" ]; then
  rel=$("$here/ld-api.sh" GET "projects/$LD_PROJECT/flags/$1/environments/$LD_ENV/releases" | jq -r '[.items[] | select(.status == "in_progress")][0] | (._id // .id) // empty')
  [ -n "$rel" ] || { echo "a progressive rollout is set but no release is in progress" >&2; exit 1; }
  # LaunchDarkly refuses a fallthrough change while an automated release runs. Rolling back serves the original variation until the patch below lands.
  [ -n "${LD_DRY_RUN:-}" ] || "$here/ld-api.sh" PUT "projects/$LD_PROJECT/flags/$1/environments/$LD_ENV/releases/$rel/stop" '{"resolution":"roll_back_all_phases_and_remove_pending_phases","comment":"Stopped to serve a fixed value (leo-adapters-launchdarkly)"}' >/dev/null
fi
patch=$(jq -nc --arg env "$LD_ENV" --arg id "$id" --arg c "Serve $2 to everybody (leo-adapters-launchdarkly)" \
  '{environmentKey: $env, comment: $c, instructions: ([{kind: "turnFlagOn"}, {kind: "updateFallthroughVariationOrRollout", variationId: $id}])}')
ldcli flags update --semantic-patch ${LD_DRY_RUN:+--dry-run true }--project "$LD_PROJECT" --flag "$1" --data "$patch" --output json >/dev/null
echo "after:"; "$here/ld-flag-get.sh" "$1"
