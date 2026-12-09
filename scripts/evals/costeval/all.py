#!/usr/bin/env python3
"""Run every (arm, case, rep) job, 3 in parallel. Resumable: finished jobs are skipped; stops at EVAL_CAP."""
import json, os, subprocess
from concurrent.futures import ThreadPoolExecutor
D = os.path.dirname(os.path.abspath(__file__))
jobs = [(a, c["id"], r) for r in (0, 1, 2, 3) for c in json.load(open(f"{D}/cases.json")) for a in ("before", "after")]
def go(j):
    p = subprocess.run(["python3", f"{D}/run.py", j[0], j[1], str(j[2])], capture_output=True, text=True)
    print((p.stdout + p.stderr[-200:]).strip(), flush=True)
with ThreadPoolExecutor(3) as ex: list(ex.map(go, jobs))
