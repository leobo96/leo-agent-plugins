# sourced by tests/run.sh; uses its helpers and variables
echo "== registry"
REG="$SRC/plugins/leo-composition-root/skills/leo-composition-root/references/registry.md"
# prints one problem per line; empty output means the registry is complete and consistent
registry_problems() {
python3 - "$SRC" <<'PY'
import re,glob,os,sys
src=sys.argv[1]; reg=src+'/plugins/leo-composition-root/skills/leo-composition-root/references/registry.md'
if not os.path.isfile(reg): print("registry.md missing"); sys.exit()
rows={}
for l in open(reg):
    m=re.match(r'\| `([^`]+)` \| (skill|agent) \| `(leo-[^`]+)` \| `([^`]+)` \| (required|optional) \|',l)
    if m:
        a,k,p,n,need=m.groups()
        if a in rows: print("alias twice: "+a)
        rows[a]=(k,p,n,need)
for a,(k,p,n,need) in rows.items():
    base=f'{src}/plugins/{p}'
    ok=(os.path.isdir(f'{base}/skills/{n}') or os.path.isdir(f'{base}/commands/{n}')) if k=='skill' else os.path.isfile(f'{base}/agents/{n}.md')
    if not ok: print(f"target missing: {a} -> {p}/{n}")
for f in glob.glob(src+'/plugins/*/skills/*-dependencies/SKILL.md')+glob.glob(src+'/plugins/*/commands/*-dependencies/SKILL.md'):
    for l in open(f):
        m=re.match(r'\| `([^`]+)` \| `(leo-[^`]+)` \| (skill|agent) `([^`]+)` \| (required|optional) \|',l)
        if not m: continue
        a,p,k,n,need=m.groups()
        if a not in rows: print("alias not in registry: "+a)
        elif rows[a]!=(k,p,n,need): print(f"row differs from {os.path.basename(os.path.dirname(f))}: {a}")
PY
}
PROBLEMS="$(registry_problems)"
check "registry lists every alias used by a dependencies skill and every row matches" "$(printf '%s\n' "$PROBLEMS" | grep -E '^(alias not in registry|row differs|registry.md missing)' | tr '\n' ';')" ""
check "every registry target exists" "$(printf '%s\n' "$PROBLEMS" | grep -E '^target missing' | tr '\n' ';')" ""
check "no alias resolves to two targets" "$(printf '%s\n' "$PROBLEMS" | grep -E '^alias twice' | tr '\n' ';')" ""
# the vocabulary lives in the registry plugin; its old name appears nowhere outside history
check "vocabulary skill lives in the registry plugin" "$(test -d "$SRC/plugins/leo-composition-root/skills/leo-composition-root-repo-concepts" || echo missing)" ""
check "the old vocabulary skill name is gone" "$(grep -rl 'leo-constitution-repo-concepts' "$SRC" --include=* 2>/dev/null | grep -vE '/(CHANGELOG\.md|\.git/|docs/raw_sources/(superpowers|dependency-map|audit-|REORG|plugin-reorg|role-mismatch|skills\.md))' | grep -v 'tests/cases/34-registry.sh' | grep -vE 'scripts/(leo-renames\.tsv|move_skills\.sh)' | tr '\n' ';')" ""
# every plugin depends on the registry and on nothing else; the registry depends on nothing
for pdir in "$SRC"/plugins/leo-*; do
  pl="$(basename "$pdir")"; dep="$(find "$pdir" \( -path "*/skills/$pl-dependencies" -o -path "*/commands/$pl-dependencies" \) -print -quit)/SKILL.md"
  if [[ "$pl" == leo-composition-root ]]; then
    check "the registry depends on nothing" "$(grep -cE '^\| `[a-z0-9-]+` \| `leo-' "$dep")" "0"
  else
    check "$pl depends only on the registry" "$(grep -E '^\| `[a-z0-9-]+` \| `leo-' "$dep" | grep -vc '^| `registry` | `leo-composition-root` | skill `leo-composition-root` | required |')" "0"
    check "$pl has the registry row" "$(grep -c '^| `registry` | `leo-composition-root` | skill `leo-composition-root` | required |' "$dep")" "1"
  fi
done
# no plugin outside the registry names another plugin or one of its skills, agents or commands
# (exceptions: the leo-admin commands and the pairs in tests/registry-name-allowlist.txt)
check "no plugin outside the registry names another plugin or skill" "$(python3 "$SRC/tests/registry-name-scan.py" "$SRC" | cut -f2,3 | tr '\n' ';')" ""
ok
