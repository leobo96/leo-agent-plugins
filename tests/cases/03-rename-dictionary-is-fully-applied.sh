# sourced by tests/run.sh; uses its helpers and variables
echo "== rename dictionary is fully applied"
[[ "$(python3 "$SRC/scripts/leo-apply-renames.py" "$SRC/plugins" "$SRC/tests" "$SRC/README.md" "$SRC/CHANGELOG.md" "$SRC/docs/raw_sources/layout.md" "$SRC/docs/raw_sources/skills.md" "$SRC/docs/raw_sources/repo-values.md" "$SRC/docs/raw_sources/settings.md" "$SRC/docs/raw_sources/companions.md" "$SRC/docs/raw_sources/contributing" "$SRC/docs/raw_sources/enforcement.md" --dry-run | tail -1)" == "0 change(s) (dry run)" ]] || bad "scripts/leo-renames.tsv has renames not yet applied in this repo"
ok
