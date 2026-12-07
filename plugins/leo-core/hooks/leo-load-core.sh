#!/usr/bin/env bash
. "$(dirname "$0")/leo-lib.sh"; leo_skip_vendored_dup "$0"
# No always-loaded rules file — rules live in skills (leo-agent-behavior-rules, leo-typescript-rules).
exit 0
