#!/usr/bin/env bash
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
while IFS= read -r p; do
  [ -n "$p" ] && git rm -q --ignore-unmatch -- "$p"
done < archive/paths-to-delete.txt
git rm -rq --ignore-unmatch -- archive
echo "Done. Now: git commit -m 'Remove superseded paths after leo-visual phases 1-5' && git push"
