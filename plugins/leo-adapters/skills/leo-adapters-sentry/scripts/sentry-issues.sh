#!/usr/bin/env bash
# Usage: SENTRY_ORG=<org> sentry-issues.sh [query] [period]
set -euo pipefail
: "${SENTRY_ORG:?set SENTRY_ORG (Plannix: plannix-inc)}"
q=$(python3 -c 'import sys,urllib.parse;print(urllib.parse.quote(sys.argv[1]))' "${1:-is:unresolved}")
"$(dirname "$0")/sentry-api.sh" GET "organizations/$SENTRY_ORG/issues/?query=$q&statsPeriod=${2:-14d}&limit=100&sort=date" | python3 -c '
import sys,json
d=json.load(sys.stdin)
if isinstance(d,dict): sys.exit(d.get("detail","error"))
for i in d: print(i["id"],i["shortId"],i["status"],i["count"],i["title"][:90])'
