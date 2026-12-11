#!/usr/bin/env bash
# Usage: ld-api.sh <METHOD> <path-after-/api/v2/> [json-body]
# For what ldcli has no command for (the release of a flag). The token is read from LD_ACCESS_TOKEN or ldcli's config file and goes to curl through stdin, so it never shows in `ps` or output.
set -euo pipefail
[ $# -ge 2 ] || { echo "usage: $0 <METHOD> <path> [json]" >&2; exit 2; }
T="${LD_ACCESS_TOKEN:-}"
[ -n "$T" ] || T=$(sed -nE 's/^access-token: *"?([^"]+)"?$/\1/p' "${XDG_CONFIG_HOME:-$HOME/.config}/ldcli/config.yml" 2>/dev/null | head -1)
[ -n "$T" ] || { echo "no LaunchDarkly token: run ldcli login" >&2; exit 1; }
args=(-sS --fail-with-body -X "$1" -H "Content-Type: application/json" -H "LD-API-Version: ${LD_API_VERSION:-beta}" -K -)
[ $# -ge 3 ] && args+=(-d "$3")
printf 'header = "Authorization: %s"\n' "$T" | curl "${args[@]}" "https://app.launchdarkly.com/api/v2/${2#/}"
