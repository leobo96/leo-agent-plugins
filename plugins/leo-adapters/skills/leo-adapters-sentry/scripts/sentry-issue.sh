#!/usr/bin/env bash
# Usage: SENTRY_ORG=<org> sentry-issue.sh <numeric-id>
set -euo pipefail
: "${SENTRY_ORG:?set SENTRY_ORG}"
"$(dirname "$0")/sentry-api.sh" GET "organizations/$SENTRY_ORG/issues/$1/" | python3 -c '
import sys,json
d=json.load(sys.stdin)
for k in ("shortId","status","title","count","userCount","firstSeen","lastSeen","permalink"): print(k+":",d.get(k))'
