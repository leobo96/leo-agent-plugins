#!/usr/bin/env bash
# Usage: LD_PROJECT=<project> LD_ENV=<environment> ld-flag-get.sh <flag-key>
# Read-only. Prints the flag's variations and the targeting of one environment. The token is read by ldcli from its config or LD_ACCESS_TOKEN and is never printed.
set -euo pipefail
: "${LD_PROJECT:?set LD_PROJECT}" "${LD_ENV:?set LD_ENV}"
[ $# -eq 1 ] || { echo "usage: $0 <flag-key>" >&2; exit 2; }
ldcli flags get --project "$LD_PROJECT" --flag "$1" --env "$LD_ENV" --output json |
  jq --arg env "$LD_ENV" '{key, kind, variations: [.variations | to_entries[] | {index: .key, id: .value._id, value: .value.value}], environment: (.environments[$env] | {on, offVariation, fallthrough, rules, targets, prerequisites})}'
