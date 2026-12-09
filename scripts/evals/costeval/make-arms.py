#!/usr/bin/env python3
"""Build the before/after system prompts from two git refs: the leo-router agent body plus the
tiers, agent-budget and review playbook references. Usage: make-arms.py BEFORE_REF AFTER_REF [OUT_DIR]"""
import subprocess, sys, os, re
before, after = sys.argv[1], sys.argv[2]
out = sys.argv[3] if len(sys.argv) > 3 else os.path.join(os.path.dirname(os.path.abspath(__file__)), "arms")
AGENT = "plugins/leo-router/agents/leo-router.md"
REF = "plugins/leo-soft-skills/skills/leo-router-manager-playbook/references/%s.md"
def show(ref, path): return subprocess.run(["git", "show", f"{ref}:{path}"], check=True, capture_output=True, text=True).stdout
for arm, ref in (("before", before), ("after", after)):
    body = re.sub(r"\A---\n.*?\n---\n+", "", show(ref, AGENT), flags=re.S)
    parts = [body.rstrip("\n")] + [show(ref, REF % n).strip("\n") for n in ("tiers", "agent-budget", "review")]
    os.makedirs(f"{out}/{arm}", exist_ok=True)
    open(f"{out}/{arm}/system.md", "w").write("\n\n".join(parts) + "\n")
    print(arm, ref)
