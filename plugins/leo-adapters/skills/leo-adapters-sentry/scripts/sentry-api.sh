#!/usr/bin/env bash
# Usage: SENTRY_ORG=<org> sentry-api.sh <METHOD> <path-after-/api/0/> [json-body]
set -euo pipefail
[ $# -ge 2 ] || { echo "usage: $0 <METHOD> <path> [json]" >&2; exit 2; }
T=$(grep -E '^token' "$HOME/.sentryclirc" | sed -E 's/token *= *//' | grep '^sntryu_' | head -1)
[ -n "$T" ] || { echo "no sntryu_ token in ~/.sentryclirc" >&2; exit 1; }
args=(-s -X "$1" -H "Authorization: Bearer $T" -H "Content-Type: application/json")
[ $# -ge 3 ] && args+=(-d "$3")
curl "${args[@]}" "https://sentry.io/api/0/$2"
