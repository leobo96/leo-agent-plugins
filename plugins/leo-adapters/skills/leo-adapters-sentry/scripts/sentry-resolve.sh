#!/usr/bin/env bash
# Usage: SENTRY_ORG=<org> sentry-resolve.sh <numeric-id> <next-release|now|reopen>
set -euo pipefail
: "${SENTRY_ORG:?set SENTRY_ORG}"
[ $# -eq 2 ] || { echo "usage: $0 <id> <next-release|now|reopen>" >&2; exit 2; }
case "$2" in
  next-release) body='{"status":"resolved","statusDetails":{"inNextRelease":true}}';;
  now) body='{"status":"resolved"}';;
  reopen) body='{"status":"unresolved"}';;
  *) echo "mode must be next-release|now|reopen" >&2; exit 2;;
esac
"$(dirname "$0")/sentry-api.sh" PUT "organizations/$SENTRY_ORG/issues/$1/" "$body" | python3 -c '
import sys,json
d=json.load(sys.stdin); print(d.get("shortId"),d.get("status"),d.get("detail",""))'
