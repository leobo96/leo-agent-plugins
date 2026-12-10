#!/usr/bin/env python3
"""Build the before/after system prompts from two git refs: the leo-ctpo agent body plus the
playbook references (`flow`, or `tiers`, `agent-budget` and `review` at refs before the merge). Usage: make-arms.py BEFORE_REF AFTER_REF [OUT_DIR]"""
import subprocess, sys, os, re
before, after = sys.argv[1], sys.argv[2]
out = sys.argv[3] if len(sys.argv) > 3 else os.path.join(os.path.dirname(os.path.abspath(__file__)), "arms")
AGENT = "plugins/leo-ctpo/agents/leo-ctpo.md"
REF = "plugins/leo-shared/skills/leo-shared-routing/references/%s.md"
def show(ref, path): return subprocess.run(["git", "show", f"{ref}:{path}"], check=True, capture_output=True, text=True).stdout
for arm, ref in (("before", before), ("after", after)):
    body = re.sub(r"\A---\n.*?\n---\n+", "", show(ref, AGENT), flags=re.S)
    try: names = ("flow",); show(ref, REF % "flow")
    except subprocess.CalledProcessError: names = ("tiers", "agent-budget", "review")
    parts = [body.rstrip("\n")] + [show(ref, REF % n).strip("\n") for n in names]
    os.makedirs(f"{out}/{arm}", exist_ok=True)
    open(f"{out}/{arm}/system.md", "w").write("\n\n".join(parts) + "\n")
    print(arm, ref)
