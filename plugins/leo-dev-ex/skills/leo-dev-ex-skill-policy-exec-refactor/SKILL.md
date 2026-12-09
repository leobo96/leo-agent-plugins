---
name: leo-dev-ex-skill-policy-exec-refactor
description: Use when asked to split a skill's policy (rules, output contract) from its execution (commands, scripts, ids) — the policy/exec pattern. Read-only: moves mechanics into references/ and scripts/, never changes what a skill does.
---
# Policy/exec refactor skill

This skill documents how to refactor any `SKILL.md` so that **policy** (what must be true) lives in `SKILL.md` and **execution** (how to do it) lives in `references/*.md` and `scripts/*.py`.

## The pattern

| Layer | File | Holds | Example |
|---|---|---|---|
| Policy | `SKILL.md` | When to use the skill, rules, consent boundary, output contract, guard rails | "Fix only new failures", "Never `--no-verify`" |
| Mechanism | `references/*.md` | Commands, flags, query payloads, step-by-step procedures | `gh pr view ... --json ...`, `git rev-list --count HEAD..origin/<base>` |
| Mechanism | `scripts/*.py` | Executable code with exit codes and structured output | `bin/leo-ci-failures.py` → `skills/leo-qa-ci-failure-fixer/scripts/leo-ci-failures.py` |

**The rule of thumb:** if you can write it as a rule, it belongs in `SKILL.md`. If it is a command, a flag, a query or an id, it belongs in `references/` or `scripts/`.

## Dry-run first, ask before applying

The refactor rewrites other skills' `SKILL.md` and `references/`, so it never runs live in one step.
1. **Dry-run:** audit the skill (step 1 below) and show the planned moves: what leaves `SKILL.md`, the new `references/` and `scripts/` files, with a diff of each. Write nothing.
2. **Ask:** ask once via ask-user to apply the shown plan; on a no or an edit request, stop and revise.
3. **Apply live:** only after a yes, make exactly the shown changes. Edit files only: never stage or commit. Moving mechanics must not change what the skill does.

## Refactor steps

1. **Audit** the skill: flag every line containing shell invocations (`python3`, `bash`, `gh`, `jq`, `git`), inline file paths (`references/`, `scripts/`, `bin/`), `${HERMES_SKILL_DIR}`, or imperative execution words (`Run`, `Execute`, `Call`, `Invoke`) followed by command-looking text.

2. **Create `references/<skill>-execution.md`** — move every command, flag and procedure there. One heading per step in `SKILL.md`; each heading says "see `references/<skill>-execution.md`".

3. **Strip `SKILL.md`** — replace command invocations with "see `references/<skill>-execution.md`". Keep: purpose, when to invoke, guard rails, output format, consent boundary.

4. **Create `scripts/<name>.py`** — if the skill calls an existing script (`bin/leo-dev-ex-add-rule.py`, `bin/leo-dev-ex-session-prompt-audit.py`, `bin/leo-ci-failures.py`), move it into the skill's `scripts/` folder so its path is relative to the skill folder and resolves identically in every harness.

5. **Update references** — the `references/` files that were cross-linked by inline paths now point at the new `references/*.md` files.

6. **Validate** — `hermes plugins validate .` must pass with zero skill errors; `bash tests/run.sh` must be green.

## Corpus-level references

- `references/corpus-audit.md` — how to audit a whole skills corpus for policy/exec compliance: scan every `SKILL.md`, flag inline commands, identify skills that need refactoring, produce a refactor plan.
- `references/script-extraction-plan.md` — how to plan which commands to extract into `scripts/*.py`: identify complex multi-tool pipelines, gh/jq/git combos, and repeated command patterns that benefit from being a Python script with structured output.
- `references/refactor-execution.md` — how to execute the refactor across a corpus: order of operations, dependency management between skills, validation at each step, rollback strategy.

## Conventions to preserve

- `SKILL.md` frontmatter: line 1 `---`, line 2 `name:`, line 3 `description: Use when ...` (unquoted — a plain YAML scalar cannot contain `": "`; reword instead of quoting).
- `allowed-tools` is a comma-separated string, never a YAML list.
- `argument-hint` is quoted when YAML would read it as a flow sequence (`[watch]`).
- Script path is always relative to the skill folder: `scripts/<name>.py`.
- Bin scripts live near the consumer: if a script in `bin/` (or another plugin's `bin/`) is used by a skill in a different plugin, move it into the using skill's `scripts/` folder so its path resolves identically in every harness. Never reference `${CLAUDE_PLUGIN_ROOT}/bin/<name>.py` or another plugin's `bin/` from a skill's `SKILL.md` or `references/`.
- No `${CLAUDE_PLUGIN_ROOT}` — Hermes does not substitute it. Use `<skill dir>/scripts/<name>.py` or a variable both harnesses expand.

## Result

After the refactor, `SKILL.md` shrinks (e.g. the pipeline repair 9.6 KB → 5.5 KB), the model reads pure policy, and the mechanics are testable scripts with exit codes.
