#!/usr/bin/env bash
# Usage: my-open.sh [TEAM]
set -euo pipefail
if [ $# -ge 1 ]; then linear issue mine --team "$1"; else linear issue mine; fi
