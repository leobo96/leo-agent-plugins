#!/usr/bin/env bash
# Symlinks every tracked skill into the (gitignored) .claude/skills/ so agents can preload them.
# Sources: .agent-catalog/skills/<name> and vendored plugin mirrors at .agent-catalog/plugins/<plugin>/skills/<name>.
set -eu
root="$(git rev-parse --show-toplevel)"
mkdir -p "$root/.claude/skills"
for skill in "$root"/.agent-catalog/skills/*/ "$root"/.agent-catalog/plugins/*/skills/*/ "$root"/.agent-catalog/plugins/*/skills/*/*/ "$root"/.agent-catalog/plugins/*/skills/*/*/*/; do
  [ -d "$skill" ] || continue
  [ -f "$skill/SKILL.md" ] || { ls "$skill"/*/SKILL.md >/dev/null 2>&1 && continue; }
  name="$(basename "$skill")"
  rel="${skill#"$root"/}"
  [ -e "$root/.claude/skills/$name" ] || ln -s "../../${rel%/}" "$root/.claude/skills/$name"
done
ls "$root/.claude/skills" | wc -l | xargs echo "skills linked:"
