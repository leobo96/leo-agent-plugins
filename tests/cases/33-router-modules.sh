# sourced by tests/run.sh; uses its helpers and variables
echo "== modules are plugins; each reaches others only through its dependencies skill"
MOD="$SRC/plugins/leo-registry/skills/leo-registry/references/modules.md"
# independent plugins use no alias, name no module and have no dependencies skill or registry entry
INDEPENDENT=" leo-guardians "
plugins=$(ls "$SRC/plugins" | grep '^leo-' | grep -v -x -F -f <(printf '%s\n' $INDEPENDENT) | sort)
described=$(grep -oE '^## `leo-[a-z-]+`' "$MOD" | grep -oE 'leo-[a-z-]+' | sort)
check "every plugin is described in the composition root" "$(comm -23 <(printf '%s\n' "$plugins") <(printf '%s\n' "$described") | tr '\n' ' ')" ""
nodeps=$(for p in "$SRC"/plugins/leo-*; do n="$(basename "$p")"; [[ "$INDEPENDENT" == *" $n "* ]] && continue; find "$p" \( -path "*/skills/$n-dependencies" -o -path "*/commands/$n-dependencies" \) -print -quit | grep -q . || printf '%s ' "$n"; done)
check "every plugin has a dependencies skill" "$nodeps" ""
bad=""
for p in "$SRC"/plugins/leo-*; do
  n="$(basename "$p")"; [[ "$n" == leo-registry ]] && continue; dep="$(find "$p" \( -path "*/skills/$n-dependencies" -o -path "*/commands/$n-dependencies" \) -print -quit)/SKILL.md"
  [[ -f "$dep" ]] || continue
  defined=$(grep -oE '^\| `[a-z0-9-]+` \|' "$SRC/plugins/leo-registry/skills/leo-registry/references/registry.md" | grep -oE '[a-z0-9-]+' | sort -u)
  used=$(find "$p" -name '*.md' -not -path '*/evals/*' -not -path '*/eval/*' -not -path "*-dependencies/*" -print0 2>/dev/null | xargs -0 grep -hoE '`[a-z0-9-]+` dependenc(y|ies)' 2>/dev/null | grep -oE '`[a-z0-9-]+`' | tr -d '`' | sort -u)
  undefined=$(comm -13 <(printf '%s\n' "$defined") <(printf '%s\n' "$used") | grep -v '^$' | tr '\n' ' ')
  [[ -z "$undefined" ]] || bad="$bad$n:$undefined"
done
check "every dependency alias a plugin uses is defined in the registry" "$bad" ""
bad_target=$(for f in "$SRC"/plugins/*/skills/*-dependencies/SKILL.md "$SRC"/plugins/*/commands/*-dependencies/SKILL.md; do [[ -f "$f" ]] || continue; grep -E '^\| `[a-z0-9-]+` \| `leo-[a-z-]+` \| (skill|agent) `' "$f" | while IFS= read -r row; do
  plugin=$(printf '%s' "$row" | grep -oE '`leo-[a-z-]+`' | head -1 | tr -d '`'); kind=$(printf '%s' "$row" | grep -oE '\| (skill|agent) ' | grep -oE 'skill|agent'); name=$(printf '%s' "$row" | grep -oE '(skill|agent) `[^`]+`' | grep -oE '`[^`]+`' | tr -d '`')
  [[ -d "$SRC/plugins/$plugin" ]] || { printf '%s ' "$plugin"; continue; }
  find "$SRC/plugins/$plugin" \( -path "*/skills/$name" -o -path "*/commands/$name" -o -path "*/agents/$name.md" \) -print -quit | grep -q . || printf '%s/%s ' "$plugin" "$name"
done; done)
check "every dependency a dependencies skill resolves to exists" "$bad_target" ""
# no dependency cycles between modules
cycles=$(python3 - "$SRC" <<'PY'
import re,glob,sys
g={}
for f in glob.glob(sys.argv[1]+'/plugins/*/*/*-dependencies/SKILL.md'):
    p=f.split('/plugins/')[1].split('/')[0]
    g[p]={m for m in re.findall(r'^\| `[a-z0-9-]+` \| `(leo-[a-z-]+)`',open(f).read(),re.M)}-{p}
state={}
def dfs(n,path):
    state[n]=1
    for m in g.get(n,()):
        if state.get(m)==1: print(' > '.join(path+[n,m])); return
        if m not in state: dfs(m,path+[n])
    state[n]=2
for n in g:
    if n not in state: dfs(n,[])
PY
)
check "no dependency cycles between modules" "$cycles" ""
ok
