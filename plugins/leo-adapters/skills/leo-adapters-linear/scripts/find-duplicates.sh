#!/usr/bin/env bash
# Usage: find-duplicates.sh <TEAM> <text>
set -euo pipefail
[ $# -ge 2 ] || { echo "usage: $0 <TEAM> <text>" >&2; exit 2; }
linear issue query --team "$1" --search "$2" | head -15
