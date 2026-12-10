#!/usr/bin/env bash
# Blocks watch-mode `pnpm test-ct`, which never exits.
. "$(dirname "$0")/../leo-lib.sh"; leo_skip_vendored_dup "$0"; leo_require_jq
cmd=$(leo_hook_command "$(cat)")
if printf '%s' "$cmd" | grep -Eq '(^|[;&|] *)pnpm( +-C +[^ ]+)?( +run)? +test-ct( |$|;|&|\|)'; then
  echo "[leo] Blocked: 'pnpm test-ct' is watch mode and never exits. Run a one-shot command instead (vitest run --project=<name> <file>, or test-ct:ci); only repos that still have browser-mode CT define these scripts." >&2
  exit 2
fi
exit 0
