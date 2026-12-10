#!/usr/bin/env bash
# Usage: [SENTRY_URL=https://us.sentry.io] sentry-api.sh <METHOD> <path-after-/api/0/> [json-body]
# SENTRY_URL defaults to https://sentry.io; set it to the org's region host (for example https://us.sentry.io).
# The token goes to curl through stdin, so it never shows in `ps`. A 4xx or 5xx response exits non-zero and prints its body.
set -euo pipefail
[ $# -ge 2 ] || { echo "usage: $0 <METHOD> <path> [json]" >&2; exit 2; }
T=$(grep -E '^token' "$HOME/.sentryclirc" | sed -E 's/token *= *//' | grep '^sntryu_' | head -1 || true)
[ -n "$T" ] || { echo "no sntryu_ token in ~/.sentryclirc" >&2; exit 1; }
base="${SENTRY_URL:-https://sentry.io}"
case "$base" in https://*) ;; *) echo "SENTRY_URL must be https" >&2; exit 2 ;; esac
args=(-sS -L --proto-redir =https --fail-with-body -X "$1" -H "Content-Type: application/json" -K -)
[ $# -ge 3 ] && args+=(-d "$3")
printf 'header = "Authorization: Bearer %s"\n' "$T" | curl "${args[@]}" "${base%/}/api/0/$2"
