# Refactor execution

Execute the policy/exec refactor across a skills corpus. Order matters: validate at each step, roll back if anything breaks.

## Phase 1 — Plan (read-only)

1. Run `references/corpus-audit.md` to inventory all skills
2. Identify skills needing refactor (inline commands in `SKILL.md`)
3. For each skill needing refactor, check if `references/*.md` already exists
4. Prioritize: skills with most inline commands first, then skills called by others

## Phase 2 — Extract references (one skill at a time)

For each skill needing refactor:

1. Create `references/<skill>-execution.md`
2. Move every command, flag, query payload, procedure there
3. Each heading in `references/` maps to a step in `SKILL.md`
4. Each heading says "see `references/<skill>-execution.md`"

Validate after each skill:
```bash
bash tests/run.sh
```

## Phase 3 — Strip SKILL.md (one skill at a time)

For each skill with `references/*.md`:

1. Replace inline command invocations with `see references/<skill>-execution.md`
2. Keep: purpose, when to invoke, guard rails, output format, consent boundary
3. Remove all executable command backticks (prose examples about commands are OK)

Validate after each skill:
```bash
bash tests/run.sh
```

## Phase 4 — Extract scripts (one skill at a time)

For each skill with complex commands that benefit from being a Python script:

1. Create `scripts/<name>.py` following the script structure in `references/script-extraction-plan.md`
2. Update `references/<skill>-execution.md`: replace inline command with `python3 scripts/<name>.py <args>`
3. Make the script executable: `chmod +x scripts/<name>.py`

Validate after each skill:
```bash
bash tests/run.sh
```

## Phase 5 — Move bin scripts into using plugins

If a script in `bin/` (or another plugin's bin/) is used by a skill in a different plugin:

1. Move the script into the using skill's `scripts/` folder
2. Update all references: `${CLAUDE_PLUGIN_ROOT}/bin/<name>.py` → `scripts/<name>.py`
3. Update `references/` files in all skills that reference it
4. Delete the old bin script from the source plugin

## Phase 6 — Final validation

1. `bash tests/run.sh` — all tests pass
2. `hermes plugins validate .` — zero skill errors
3. Every `SKILL.md` passes frontmatter check: line 1 `---`, line 2 `name:`, line 3 `description: Use when ...`
4. No `${CLAUDE_PLUGIN_ROOT}` references remain
5. No inline executable commands remain in `SKILL.md` bodies (prose examples OK)

## Rollback strategy

If any step breaks tests:

1. `git checkout -- <affected-files>` to revert
2. Re-apply the change more carefully
3. Never skip validation — one broken skill blocks the whole corpus

## Dependency order

Refactor in this order to minimize breakage:

1. **Leaf skills** (no other skills reference them) — the `leo-qa` module (ci-failure-fixer), the `leo-soft-skills` module (dev-servers), the `leo-platform` module (leo-platform-retarget-branch)
2. **Shared skills** (other skills reference them) — `leo-dev-ex-add-rule`, the `leo-product` module (eng-coder-spec-driven)
3. **Orchestrator skills** — the `leo-soft-skills` module (manager-playbook), the `leo-soft-skills` module (manager-onboard), `leo-dev-ex-skill-policy-exec-refactor`
