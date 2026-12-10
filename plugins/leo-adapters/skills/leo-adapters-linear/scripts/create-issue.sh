#!/usr/bin/env bash
# Usage: create-issue.sh <TEAM> <title> <description-file>
set -euo pipefail
[ $# -eq 3 ] || { echo "usage: $0 <TEAM> <title> <description-file>" >&2; exit 2; }
[ -f "$3" ] || { echo "no such file: $3" >&2; exit 2; }
echo "Possible duplicates:"; linear issue query --team "$1" --search "$(echo "$2" | cut -d' ' -f1-4)" | head -8
linear issue create --team "$1" -t "$2" --description-file "$3"
