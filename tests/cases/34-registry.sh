# sourced by tests/run.sh; uses its helpers and variables
echo "== registry"
REG="$SRC/plugins/leo-registry/skills/leo-registry/references/registry.md"
# prints one problem per line; empty output means every registry row resolves
registry_problems() {
python3 - "$SRC" <<'PY'
import re,glob,os,sys
src=sys.argv[1]; reg=src+'/plugins/leo-registry/skills/leo-registry/references/registry.md'
if not os.path.isfile(reg): print("registry.md missing"); sys.exit()
def target_ok(p,n):
    base=f'{src}/plugins/{p}'
    return os.path.isdir(f'{base}/skills/{n}') or os.path.isdir(f'{base}/commands/{n}') or os.path.isfile(f'{base}/agents/{n}.md')
rows={}
for l in open(reg):
    m=re.match(r'\| `([^`]+)` \| (capability|knowledge) \| `(leo-[^`]+)` \| (`[^`]+`|-) \| (required|optional) \|',l)
    if m:
        a,t,p,n,need=m.groups()
        if a in rows: print("alias twice: "+a)
        rows[a]=(t,p,n.strip('`'),need)
# module kinds are declared once, in the modules.md headings
kinds={}
mod=src+'/plugins/leo-registry/skills/leo-registry/references/modules.md'
for l in open(mod):
    m=re.match(r'## `(leo-[a-z-]+)` \((role|library|enforced)\)',l)
    if m: kinds[m.group(1)]=m.group(2)
for a,(t,p,n,need) in rows.items():
    if n=='-' or not target_ok(p,n):
        print(f"target missing: {a} -> {p}/{n}")
    # a capability into a role module names the agent interface, never a skill
    if t=='capability' and kinds.get(p)=='role' and not os.path.isfile(f'{src}/plugins/{p}/agents/{n}.md'):
        print(f"capability bypass: {a} -> {p}/{n} (role module, target is not an agent)")
    if p not in kinds:
        print(f"module kind undeclared: {p} (alias {a})")
PY
}
PROBLEMS="$(registry_problems)"
check "every registry target exists" "$(printf '%s' "$PROBLEMS" | grep -E '^target missing' | tr '\n' ';')" ""
check "no alias resolves to two targets" "$(printf '%s' "$PROBLEMS" | grep -E '^alias twice' | tr '\n' ';')" ""
check "capability aliases into role modules target the agent" "$(printf '%s' "$PROBLEMS" | grep -E '^capability bypass' | tr '\n' ';')" ""
check "every alias target plugin declares its module kind" "$(printf '%s' "$PROBLEMS" | grep -E '^module kind undeclared' | tr '\n' ';')" ""
# the vocabulary lives in the registry plugin; its old name appears nowhere outside history
check "vocabulary skill lives in the registry plugin" "$(test -d "$SRC/plugins/leo-registry/skills/leo-registry-repo-concepts" || echo missing)" ""
check "the old vocabulary skill name is gone" "$(grep -rl 'leo-shared-repo-concepts' "$SRC" --include=* 2>/dev/null | grep -vE '/(CHANGELOG\.md|\.git/|docs/raw_sources/(superpowers|dependency-map|audit-|REORG|plugin-reorg|role-mismatch|skills\.md))' | grep -v 'tests/cases/34-registry.sh' | grep -vE 'scripts/(leo-renames\.tsv|move_skills\.sh)' | tr '\n' ';')" ""
# the independent plugins use no alias and name no other plugin
for pdir in "$SRC"/plugins/leo-*; do
  pl="$(basename "$pdir")"
  if [[ "$pl" == leo-guardians ]]; then
    check "$pl is independent: no skills, no alias, no other plugin named" "$(ls "$pdir/skills" 2>/dev/null; grep -rlE '[a-z0-9-]+` dependenc(y|ies)|leo-(ctpo|registry|shared|product|qa|security|platform|dev-ex|prod-ops|librarian|admin|adapters)\b' "$pdir" --include=*.md --include=*.sh --include=*.json 2>/dev/null | grep -v biome-plugins/__fixtures__)" ""
  elif [[ "$pl" == leo-adapters ]]; then
    check "$pl is independent: no repo-vocabulary alias" "$(grep -rl 'repo-vocabulary' "$pdir" --include=*.md 2>/dev/null | tr '\n' ' ')" ""
  fi
done
# no plugin outside the registry names another plugin or one of its skills, agents or commands
# (exceptions: the leo-admin commands and the pairs in tests/registry-name-allowlist.txt)
check "no plugin outside the registry names another plugin or skill" "$(python3 "$SRC/tests/registry-name-scan.py" "$SRC" | cut -f2,3 | tr '\n' ';')" ""
# every adapter a port skill names exists in the adapters plugin
check "every adapter named in a port skill exists" "$(grep -rhoE 'leo-adapters-[a-z-]+' "$SRC"/plugins/leo-adapters/skills/leo-adapters-tracker/SKILL.md "$SRC"/plugins/leo-adapters/skills/leo-adapters-support-inbox/SKILL.md "$SRC"/plugins/leo-adapters/skills/leo-adapters-error-monitor/SKILL.md | sort -u | while read -r n; do [[ -d "$SRC/plugins/leo-adapters/skills/$n" ]] || printf '%s ' "$n"; done)" ""
ok
