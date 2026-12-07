# Orchestrator sync — execution

Command mechanics behind the `leo-tech-lead-orchestrator-sync-personal` policy. `SKILL.md` carries the orchestration-layering rules; this file carries the exact shell invocations.

## Step 1 — Resolve the repo orchestrator

```bash
python3 -I scripts/resolve-repo-orchestrator.py
```

Exit 3: the repo has no orchestrator of its own, stop and say so. Else it prints the repo orchestrator path, the skill prefix (e.g. `plannix:`, empty for a project agent) and the repo name.

## Step 2 — Compute sha7

```bash
python3 -I -c "import hashlib,sys;print(hashlib.sha1(open(sys.argv[1]).read().encode()).hexdigest()[:7])" <path>
```

## Step 8 — Compile the agent (optional)

Only when Leo wants a compiled agent instead of runtime layering:

```bash
python3 -I scripts/build-agent.py --repo-orchestrator <path> --extras $TMPDIR/leo-extras-<repo>.md --out <repo>/.claude/agents/personal-leo-orchestrator.md --skill-prefix <prefix>
```

## Step 9 — Gitignore and settings

```bash
git rev-parse --path-format=absolute --git-common-dir
```

Add `.claude/agents/personal-leo-orchestrator.md` to `<git-common-dir>/info/exclude` if missing, and ensure the repo's `.claude/settings.local.json` has `"agent": "leo-tech-lead"` (add it if missing, keep other keys).
