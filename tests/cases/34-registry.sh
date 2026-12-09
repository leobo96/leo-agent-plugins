# sourced by tests/run.sh; uses its helpers and variables
echo "== registry"
REG="$SRC/plugins/leo-registry/skills/leo-registry/references/registry.md"
# prints one problem per line; empty output means the registry and the Provides tables agree
registry_problems() {
python3 - "$SRC" <<'PY'
import re,glob,os,sys
src=sys.argv[1]; reg=src+'/plugins/leo-registry/skills/leo-registry/references/registry.md'
if not os.path.isfile(reg): print("registry.md missing"); sys.exit()
def target_ok(p,k,n):
    base=f'{src}/plugins/{p}'
    return (os.path.isdir(f'{base}/skills/{n}') or os.path.isdir(f'{base}/commands/{n}')) if k=='skill' else os.path.isfile(f'{base}/agents/{n}.md')
rows={}
for l in open(reg):
    m=re.match(r'\| `([^`]+)` \| (capability|knowledge) \| `(leo-[^`]+)` \| (`[^`]+`|-) \| (required|optional) \|',l)
    if m:
        a,t,p,n,need=m.groups()
        if a in rows: print("alias twice: "+a)
        rows[a]=(t,p,n.strip('`'),need)
provides={}
for f in glob.glob(src+'/plugins/*/skills/*-dependencies/SKILL.md')+glob.glob(src+'/plugins/*/commands/*-dependencies/SKILL.md'):
    p=f.split('/plugins/')[1].split('/')[0]
    sec=re.search(r'## Provides\n(.*?)(?=\n## |\Z)',open(f).read(),re.S)
    if not sec: continue
    for l in sec.group(1).split('\n'):
        m=re.match(r'\| `([^`]+)` \| (skill|agent) \| `([^`]+)` \|',l)
        if m: provides[(p,m.group(1))]=(m.group(2),m.group(3))
for a,(t,p,n,need) in rows.items():
    if t=='knowledge':
        if n=='-' or not target_ok(p,'skill',n): print(f"target missing: {a} -> {p}/{n}")
    else:
        if n!='-': print(f"capability row names a skill: {a}")
        pr=provides.get((p,a))
        if not pr: print(f"no Provides row: {a} in {p}")
        elif not target_ok(p,*pr): print(f"target missing: {a} -> {p}/{pr[1]}")
for (p,a) in provides:
    if a not in rows or rows[a][0]!='capability' or rows[a][1]!=p: print(f"Provides row without capability row: {a} in {p}")
for f in glob.glob(src+'/plugins/*/skills/*-dependencies/SKILL.md')+glob.glob(src+'/plugins/*/commands/*-dependencies/SKILL.md'):
    for l in open(f):
        m=re.match(r'\| `([^`]+)` \| `(leo-[^`]+)` \| (skill|agent) `([^`]+)` \| (required|optional) \|',l)
        if m and m.group(1) not in rows: print("alias not in registry: "+m.group(1))
PY
}
PROBLEMS="$(registry_problems)"
check "registry and Provides tables agree" "$(printf '%s' "$PROBLEMS" | grep -vE '^(target missing|alias twice|$)' | tr '\n' ';')" ""
check "every registry target exists" "$(printf '%s' "$PROBLEMS" | grep -E '^target missing' | tr '\n' ';')" ""
check "no alias resolves to two targets" "$(printf '%s' "$PROBLEMS" | grep -E '^alias twice' | tr '\n' ';')" ""
# the vocabulary lives in the registry plugin; its old name appears nowhere outside history
check "vocabulary skill lives in the registry plugin" "$(test -d "$SRC/plugins/leo-registry/skills/leo-registry-repo-concepts" || echo missing)" ""
check "the old vocabulary skill name is gone" "$(grep -rl 'leo-shared-repo-concepts' "$SRC" --include=* 2>/dev/null | grep -vE '/(CHANGELOG\.md|\.git/|docs/raw_sources/(superpowers|dependency-map|audit-|REORG|plugin-reorg|role-mismatch|skills\.md))' | grep -v 'tests/cases/34-registry.sh' | grep -vE 'scripts/(leo-renames\.tsv|move_skills\.sh)' | tr '\n' ';')" ""
# every plugin depends on the registry and on nothing else; the registry depends on nothing
for pdir in "$SRC"/plugins/leo-*; do
  pl="$(basename "$pdir")"; dep="$(find "$pdir" \( -path "*/skills/$pl-dependencies" -o -path "*/commands/$pl-dependencies" \) -print -quit)/SKILL.md"
  if [[ " leo-guardians " == *" $pl "* ]]; then
    check "$pl is independent: no dependencies skill, no alias, no other plugin named" "$(ls "$pdir/skills" 2>/dev/null; grep -rlE '[a-z0-9-]+` dependenc(y|ies)|leo-(ctpo|registry|shared|product|qa|security|platform|dev-ex|prod-ops|librarian|admin|adapters)\b' "$pdir" --include=*.md --include=*.sh --include=*.json 2>/dev/null | grep -v biome-plugins/__fixtures__)" ""
  elif [[ "$pl" == leo-adapters ]]; then
    check "$pl is independent: no module rows, no repo-vocabulary alias" "$(grep -cE '^\| `[a-z0-9-]+` \| `leo-' "$dep"; grep -rl 'repo-vocabulary' "$pdir" --include=*.md 2>/dev/null | tr '\n' ' ')" "0"
  elif [[ "$pl" == leo-registry ]]; then
    check "the registry depends on nothing" "$(grep -cE '^\| `[a-z0-9-]+` \| `leo-' "$dep")" "0"
  else
    check "$pl depends only on the registry" "$(grep -E '^\| `[a-z0-9-]+` \| `leo-' "$dep" | grep -vc '^| `registry` | `leo-registry` | skill `leo-registry` | required |')" "0"
    check "$pl has the registry row" "$(grep -c '^| `registry` | `leo-registry` | skill `leo-registry` | required |' "$dep")" "1"
  fi
done
# no plugin outside the registry names another plugin or one of its skills, agents or commands
# (exceptions: the leo-admin commands and the pairs in tests/registry-name-allowlist.txt)
check "no plugin outside the registry names another plugin or skill" "$(python3 "$SRC/tests/registry-name-scan.py" "$SRC" | cut -f2,3 | tr '\n' ';')" ""
# every adapter a port skill names exists in the adapters plugin
check "every adapter named in a port skill exists" "$(grep -rhoE 'leo-adapters-[a-z-]+' "$SRC"/plugins/leo-adapters/skills/leo-adapters-tracker/SKILL.md "$SRC"/plugins/leo-adapters/skills/leo-adapters-support-inbox/SKILL.md "$SRC"/plugins/leo-adapters/skills/leo-adapters-error-monitor/SKILL.md | sort -u | while read -r n; do [[ -d "$SRC/plugins/leo-adapters/skills/$n" ]] || printf '%s ' "$n"; done)" ""
ok
