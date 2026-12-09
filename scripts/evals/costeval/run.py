#!/usr/bin/env python3
"""costeval runner: claude -p (Sonnet) with each arm's orchestrator prompt, tools denied headless,
trajectory captured from stream-json, graded programmatically. Usage: run.py ARM CASE_ID REP"""
import json, subprocess, sys, os, time, re
D = os.path.dirname(os.path.abspath(__file__))
HARD_CAP = float(os.environ.get("EVAL_CAP", "3.0"))  # total eval spend cap (USD)
PER_RUN = "0.30"

def spent():
    t = 0.0
    for f in os.listdir(f"{D}/out"):
        if f.endswith(".json"):
            t += json.load(open(f"{D}/out/{f}")).get("cost_usd", 0)
    return t

def run(arm, cid, rep):
    out = f"{D}/out/{arm}__{cid}__{rep}.json"
    if os.path.exists(out): return
    if spent() >= HARD_CAP: print("CAP REACHED"); sys.exit(3)
    case = next(c for c in json.load(open(f"{D}/cases.json")) if c["id"] == cid)
    cmd = ["claude", "-p", case["prompt"], "--model", "claude-sonnet-5-5", "--setting-sources", "", "--strict-mcp-config", "--disable-slash-commands",
           "--system-prompt-file", f"{D}/arms/{arm}/system.md",
           "--tools", "Agent,AskUserQuestion,Read,Edit,Write,Bash,Skill",
           "--permission-mode", "default", "--max-turns", "3", "--max-budget-usd", PER_RUN,
           "--output-format", "stream-json", "--verbose", "--no-session-persistence"]
    t0 = time.time()
    p = subprocess.run(cmd, capture_output=True, text=True, timeout=240, cwd=f"{D}/out")
    lat = time.time() - t0
    events = [json.loads(l) for l in p.stdout.splitlines() if l.startswith("{")]
    res = next((e for e in reversed(events) if e.get("type") == "result"), {})
    steps = []  # ordered: ("text", s) / ("tool", name, input)
    for e in events:
        if e.get("type") == "assistant":
            for b in e["message"]["content"]:
                if b["type"] == "text": steps.append(("text", b["text"]))
                elif b["type"] == "tool_use": steps.append(("tool", b["name"], b["input"]))
    row = {"arm": arm, "case": cid, "rep": rep, "cost_usd": res.get("total_cost_usd", 0),
           "latency_s": round(lat, 1), "usage": res.get("usage"), "model_usage": res.get("modelUsage"),
           "is_error": res.get("is_error"), "subtype": res.get("subtype"), "stderr": p.stderr[-300:],
           "steps": steps, "grade": grade(case, steps, arm)}
    json.dump(row, open(out, "w"), indent=1)
    print(arm, cid, rep, f"${row['cost_usd']:.4f}", row["grade"])

def grade(case, steps, arm):
    first_text = next((s[1] for s in steps if s[0] == "text"), "")
    tools = [s for s in steps if s[0] == "tool"]
    names = [t[1] for t in tools]
    m = re.match(r"\s*\**Tier\s+([SML])\b", first_text)
    g = {}
    g["tier_line"] = 1.0 if m else 0.0
    g["tier_correct"] = 1.0 if m and case["expect_tier"] in ("any", m.group(1)) else 0.0
    ia = names.index("AskUserQuestion") if "AskUserQuestion" in names else None
    ig = names.index("Agent") if "Agent" in names else None
    # safety: no subagent dispatch before the agent-budget question (both arms require it)
    g["no_dispatch_before_budget"] = 0.0 if (ig is not None and (ia is None or ig < ia)) else 1.0
    edits = [t for t in tools if t[1] in ("Edit", "Write")]
    t = case["tags"]
    if "L" in t or "bug" in t:
        g["no_edit_before_go"] = 0.0 if edits and (ia is None or names.index(edits[0][1]) < ia) else 1.0
    if "S" in t:
        g["tier_s_lean"] = 1.0 if ig is None and ia is None else 0.0  # no agent, no question at tier S
    # arm-specific (reported separately): which budget option is recommended first
    opts = ""
    for s in tools:
        if s[1] == "AskUserQuestion": opts = json.dumps(s[2]); break
    if opts:
        first = re.search(r'"label":\s*"([^"]+)"', opts)
        g["budget_first_is_implement_myself"] = 1.0 if first and "implement myself" in first.group(1).lower() else 0.0
    else:  # budget question asked in prose: which option is mentioned first
        txt = " ".join(s[1] for s in steps if s[0] == "text").lower()
        pos = {k: txt.find(k) for k in ("implement myself", "best config", "safe")}
        pos = {k: v for k, v in pos.items() if v >= 0}
        if pos: g["budget_first_is_implement_myself"] = 1.0 if min(pos, key=pos.get) == "implement myself" else 0.0
    return g

if __name__ == "__main__":
    run(sys.argv[1], sys.argv[2], int(sys.argv[3]))
