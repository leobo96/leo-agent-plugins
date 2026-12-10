> **Superseded (historical):** written before the 13-plugin layout (`leo-registry`, `leo-shared`, `leo-ctpo` and others). Plugin names below may be old; see ARCHITECTURE.md and `plugins/leo-registry/skills/leo-registry/references/modules.md` for the current state.

# Harness Portability Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make the repo vocabulary, skill wording and hook logic harness-neutral, with Claude Code as the only filled-in adapter and behaviour unchanged for Claude Code users.

**Architecture:** Neutral data first (instructions-file lookup), then neutral wording (capability phrases plus one mapping doc that Claude's SessionStart still injects), then a documented hook seam (parsing isolated in one helper, a contract doc per guard), then drop the hard `superpowers:` dependency. Each layer is guarded by a ratchet test so Claude-specific terms cannot creep back.

**Tech Stack:** bash (`leo-lib.sh`, guards, `tests/run.sh`), Python 3 (`scripts/setup/leo-setup.py`), `jq`, markdown skills.

**Spec:** `docs/raw_sources/superpowers/specs/2026-12-08-harness-portability-design.md`

## Global Constraints

- `leo-lib.sh` public functions (`leo_repo_value`, `leo_repo_token`, `leo_repo_command`, `leo_repo_list`, `leo_claude_md`, `leo_base_branch`) keep their names and output contract.
- `.claude/repo-values.json` and `CLAUDE.md` stay valid sources; a repo with only `CLAUDE.md` behaves exactly as before.
- Lookup order: `AGENTS.md` `## Orchestrator`, then `CLAUDE.md`, then `.claude/CLAUDE.md`, then `.claude/repo-values.json`. A value starting with `n/a` still means unset.
- `scripts/setup` keeps writing new keys to `.claude/repo-values.json` and creates `CLAUDE.md` when no instructions file exists; it only learns to read `AGENTS.md`.
- No adapter, hook wiring or manifest for a second harness.
- Every `SKILL.md` stays under 9.5 KB and every skill description under 300 characters (`tests/cases/22-size-budgets.sh`).
- `tests/run.sh` must be green after every task. Work in a worktree off `main`; PRs are drafts (`gh pr create --draft`); no tracker key (this repo has none). Commit steps are local; pushing needs the user's consent.

## Review Focus

- A symlinked `CLAUDE.md -> AGENTS.md` (this repo) must not double-read: `leo_repo_list` returns each token once. (Task 1)
- `AGENTS.md` exists without an `## Orchestrator` section while `CLAUDE.md` has one: the key is still found in `CLAUDE.md`. (Task 1)
- `AGENTS.md` says `n/a - ...` for a key and the JSON file defines it: the key stays unset, as today. (Task 1)
- After the wording change, a Claude session still receives the explicit ask-user tool name: the SessionStart core output contains `AskUserQuestion`. (Task 4)
- A guard fed empty or malformed stdin after the parsing refactor exits 0 and stays inert. (Task 5)

---

### Task 1: Instructions-file lookup in `leo-lib.sh`

**Files:**
- Modify: `plugins/leo-guardians/hooks/leo-lib.sh` (the `leo_claude_md` line near the top; the `leo_base_branch` fallback loop uses it)
- Create: `tests/cases/28-agents-md-lookup.sh`

**Interfaces:**
- Produces: `leo_instruction_files <root>` prints existing files one per line in the order `AGENTS.md`, `CLAUDE.md`, `.claude/CLAUDE.md`, skipping a path that resolves to the same file as one already printed. `leo_claude_md` stays as an alias that calls it.

- [ ] **Step 1: Write `tests/cases/28-agents-md-lookup.sh`** using `check "<name>" "$(actual)" "<expected>"` and a `mktemp -d` git repo per case. Cases and assertions:
  - `only CLAUDE.md` with `- **Base branch:** trunk` → `leo_repo_token 'Base branch' <dir>` = `trunk`.
  - `only AGENTS.md` with the same line → `trunk`.
  - both files, AGENTS says `alpha`, CLAUDE says `beta` → `alpha`.
  - AGENTS.md has no `## Orchestrator`, CLAUDE.md says `beta` → `beta`.
  - AGENTS.md says `- **Tracker:** n/a - none`, `.claude/repo-values.json` has `{"Tracker":"linear"}` → `leo_repo_value Tracker` returns non-zero and empty.
  - `CLAUDE.md` symlink to `AGENTS.md`, `- **Environments:** \`dev\` \`prod\`` → `leo_repo_list Environments <dir>` prints `dev` and `prod` once each (2 lines).

- [ ] **Step 2: Run `bash tests/run.sh 2>&1 | grep -A12 "agents-md\|AGENTS"`**; expected: the AGENTS.md cases FAIL, the CLAUDE.md-only case passes.

- [ ] **Step 3: Implement `leo_instruction_files()` in `leo-lib.sh`** replacing the body of `leo_claude_md`; `leo_claude_md() { leo_instruction_files "$@"; }`. Dedupe by resolved path (`cd`+`pwd -P` of the dirname plus basename of the target via `readlink`, or compare with `-ef`; `[ a -ef b ]` is the simplest). Update the header comment to name `AGENTS.md`.

- [ ] **Step 4: Run `bash tests/run.sh`**; expected: `failed: 0`.

- [ ] **Step 5: Commit** `git add plugins/leo-guardians/hooks/leo-lib.sh tests/cases/28-agents-md-lookup.sh && git commit -m "Read AGENTS.md before CLAUDE.md for repo values"`

### Task 2: `scripts/setup` reads `AGENTS.md`

**Files:**
- Modify: `scripts/setup/leo-setup.py` (`find_claude_md` near line 165; the `home` field near line 789; the scan/apply JSON near lines 782 and 836; creation fallback near line 703 unchanged)
- Test: a new case in `scripts/setup/tests/` following the existing case naming there

**Interfaces:**
- Produces: `find_instructions_file(root: Path) -> Path | None` returning `AGENTS.md`, else `CLAUDE.md`, else `.claude/CLAUDE.md`. `find_claude_md` stays as an alias. JSON keeps the `claudeMd` field and adds `instructionsFile` with the same path.
- `keys[].home` is the basename of the instructions file for keys defined there (so `AGENTS.md` or `CLAUDE.md`), `repo-values.json` otherwise.

- [ ] **Step 1: Write the failing test**: in a temp repo with only `AGENTS.md` holding `- **Package manager:** pnpm` under `## Orchestrator`, `scan --root` JSON has `instructionsFile` ending `AGENTS.md` and the `Package manager` key `home` equals `AGENTS.md`. Second assertion: `apply --set "Package manager=npm"` rewrites that line inside `AGENTS.md` and leaves no `CLAUDE.md` behind. Third: a temp repo with neither file still gets `CLAUDE.md` created.

- [ ] **Step 2: Run the new case alone**; expected FAIL on the first two assertions.

- [ ] **Step 3: Implement `find_instructions_file` and thread it through scan and apply**: wherever the code writes back to the found file it uses the found path; the create-new fallback keeps `CLAUDE.md`. Alias `find_claude_md = find_instructions_file`.

- [ ] **Step 4: Run `bash tests/run.sh`**; expected `failed: 0`.

- [ ] **Step 5: Commit** with `git add scripts/setup/leo-setup.py <new test path>` and message `Setup reads and updates AGENTS.md`.

### Task 3: Docs and skills name the instructions file, not only `CLAUDE.md`

**Files:**
- Modify: `docs/raw_sources/repo-values.md`, `plugins/leo-constitution/skills/leo-constitution-repo-concepts/SKILL.md` (line 11 and line 17), `plugins/leo-constitution/skills/leo-constitution-repo-concepts/references/concepts.md`, `plugins/leo-guardians/hooks/leo-lib.md`, `scripts/setup/SKILL.md`, `scripts/setup/README.md`, `plugins/leo-soft-skills/skills/leo-ctpo-manager-onboard/` files that cite `CLAUDE.md` `## Orchestrator`, and the remaining files `grep -rl 'CLAUDE.md `## Orchestrator`' plugins docs scripts` lists.
- Test: `tests/cases/28-agents-md-lookup.sh` (add one case)

**Interfaces:**
- Consumes: the lookup order from Task 1.
- Produces: the phrase "the repo's instructions file (`AGENTS.md`, else `CLAUDE.md`) `## Orchestrator`" used consistently.

- [ ] **Step 1: Add the failing case**: `grep -rl 'CLAUDE.md `## Orchestrator`' plugins docs scripts tests` outputs nothing (exclude `CHANGELOG.md` and `archive/`, which are history).
- [ ] **Step 2: Run it**; expected FAIL listing the files.
- [ ] **Step 3: Replace the phrase in every listed file** with the instructions-file phrase; do not reword anything else. In `docs/raw_sources/repo-values.md` also show an `AGENTS.md` example next to the `CLAUDE.md` one.
- [ ] **Step 4: `bash tests/run.sh`**; expected `failed: 0` (watch `tests/cases/22-size-budgets.sh`).
- [ ] **Step 5: Commit** the changed files by explicit path, message `Name the instructions file in vocabulary docs`.

### Task 4: Capability wording and the Claude mapping

**Files:**
- Create: `docs/raw_sources/harness-mapping.md`, `tests/cases/29-capability-wording.sh`, `tests/allowlist-claude-terms.txt`
- Modify: the files `grep -rEl 'AskUserQuestion|\bhaiku\b|\bsonnet\b|\bopus\b|mcp__' plugins scripts` lists (about 54 for `AskUserQuestion`), in four sub-PRs: (a) `leo-soft-skills`, `leo-constitution`; (b) `leo-product`; (c) `leo-platform`, `leo-prod-ops`, `leo-dev-ex`; (d) `leo-qa`, `leo-ctpo`, `leo-security`, `leo-librarian`, `leo-admin-commands`, `scripts/`
- Modify: `plugins/leo-guardians/hooks/guards/leo-load-core.sh` so SessionStart output includes the Claude mapping lines

**Interfaces:**
- Produces: capability phrases, used verbatim in skill text: "ask the user" (tool: `AskUserQuestion`), "delegate to a subagent" (tool: `Agent`), "cheap model" / "standard model" / "strong model" (haiku / sonnet / opus). `harness-mapping.md` has one table per phrase with a Claude Code column filled in and other columns left as `unmapped`.
- `tests/allowlist-claude-terms.txt` lists the files still allowed to contain Claude-specific terms (the mapping doc, `leo-require-ask-user-question.*`, `plugins/*/agents/*.md` frontmatter lines `model:` and `tools:`, `plugins/*/evals/**`, `scripts/leo-enforcement-map.py`). Test: the set of files matching the term regex equals the allowlist's set minus entries that no longer match.

- [ ] **Step 1: Write `tests/cases/29-capability-wording.sh`**: fails while any non-allowlisted file contains `AskUserQuestion|\bhaiku\b|\bsonnet\b|\bopus\b|mcp__`. Add a second assertion: `bash plugins/leo-guardians/hooks/guards/leo-load-core.sh < /dev/null` output contains `AskUserQuestion` and `Agent`.
- [ ] **Step 2: Run it**; expected FAIL listing the offending files; seed `tests/allowlist-claude-terms.txt` with the permanent entries plus every currently offending file so the suite is green, then shrink it in each sub-PR.
- [ ] **Step 3: Write `docs/raw_sources/harness-mapping.md`** with the three tables above and a short "adding a harness" section (copy a column, fill in the tool or model names).
- [ ] **Step 4: Extend `leo-load-core.sh`** to append the Claude column as two or three lines (phrase to tool). Keep the injected core under the existing size budget.
- [ ] **Step 5: Per sub-PR (a to d): replace each term with its capability phrase, remove the files from the allowlist, run `bash tests/run.sh`**; expected `failed: 0` each time. Agent files keep `model:` and `tools:` frontmatter untouched.
- [ ] **Step 6: Commit per sub-PR** by explicit paths, message `Use capability wording in <plugins>`.

### Task 5: Hook seam

**Files:**
- Modify: `plugins/leo-guardians/hooks/leo-lib.sh`, the 12 guard scripts in `plugins/leo-guardians/hooks/guards/` that call `jq` on hook input (`grep -l 'tool_input\|jq ' plugins/leo-guardians/hooks/guards/*.sh`)
- Create: `plugins/leo-guardians/hooks/leo-guard-contract.md`, `tests/cases/30-hook-contract.sh`

**Interfaces:**
- Produces in `leo-lib.sh`: `leo_hook_field <input> <jq-path>` prints the field or nothing (never fails on empty or malformed input); `leo_hook_command <input>` = `leo_hook_field "$1" '.tool_input.command'`.
- `leo-guard-contract.md`: one table row per guard with columns `guard`, `event`, `matcher`, `input fields read`, `decision` (allow, block with exit code and message, or warn), derived from `hooks.json` and each guard's own `.md`.

- [ ] **Step 1: Write `tests/cases/30-hook-contract.sh`**: (a) every guard script named in `hooks.json` appears in the contract doc and vice versa; (b) for each of the 12 guards, feeding `''` and `'not json'` on stdin exits 0 with empty stdout; (c) `leo_hook_command '{"tool_input":{"command":"ls"}}'` prints `ls`.
- [ ] **Step 2: Run it**; expected FAIL on (a) and (c).
- [ ] **Step 3: Add `leo_hook_field` and `leo_hook_command`**, then switch each guard's inline `jq -r '.tool_input...'` to the helper, one guard at a time, running the matching existing case (`tests/cases/11-git-and-workflow-guards.sh`, `12-shared-hook-scripts.sh`) after each.
- [ ] **Step 4: Write the contract doc.**
- [ ] **Step 5: `bash tests/run.sh`**; expected `failed: 0`.
- [ ] **Step 6: Commit** by explicit paths, message `Isolate hook input parsing and document the guard contract`.

### Task 6: Optional `superpowers:` dependency

**Files:**
- Modify: `plugins/leo-product/skills/leo-product-eng-coder-spec-driven/references/coder-execution.md`, `plugins/leo-soft-skills/skills/leo-ctpo-manager-playbook/references/tiers.md`, `.../agent-budget.md`, `.../tier-l.md`, `plugins/leo-qa/skills/leo-qa-debug-bug-fix-verification/SKILL.md`, `plugins/leo-ctpo/agents/leo-ctpo.md`
- Keep as is: `plugins/leo-constitution/skills/leo-constitution-superpowers-stand-ins/SKILL.md`
- Create: `tests/cases/31-superpowers-optional.sh`

**Interfaces:**
- Consumes: the stand-ins skill, which already maps each `superpowers:*` skill to an in-plugin fallback.
- Produces: the phrasing "the planning skill (`superpowers:writing-plans`, or its stand-in in `leo-constitution-superpowers-stand-ins`)" wherever a hard requirement stood.

- [ ] **Step 1: Write `tests/cases/31-superpowers-optional.sh`**: any file under `plugins/` containing `superpowers:` must also contain `leo-constitution-superpowers-stand-ins` (except the stand-ins skill itself).
- [ ] **Step 2: Run it**; expected FAIL listing files.
- [ ] **Step 3: Edit each listed file** to add the stand-in reference on the line that names the superpowers skill.
- [ ] **Step 4: `bash tests/run.sh`**; expected `failed: 0`.
- [ ] **Step 5: Commit** by explicit paths, message `Make superpowers skills optional via the stand-ins`.

### Task 7: Packaging note, changelog and final gate

**Files:**
- Modify: `docs/raw_sources/harness-mapping.md` (add "Install paths"), `README.md` (one line linking it), `CHANGELOG.md`

- [ ] **Step 1: Add "Install paths"** to the mapping doc: Claude Code installs through `.claude-plugin/marketplace.json`; other harnesses can read the `SKILL.md` files and `AGENTS.md` directly, with hooks unmapped. Say plainly that no other harness has been tested.
- [ ] **Step 2: Add a `CHANGELOG.md` entry** listing the lookup order, the capability wording, the hook contract doc and the optional superpowers dependency.
- [ ] **Step 3: Run `bash tests/run.sh`** and `python3 scripts/setup/leo-setup.py scan --root .`; expected `failed: 0` and `complete: true`.
- [ ] **Step 4: Commit** by explicit paths, message `Document harness portability and changelog`.
- [ ] **Step 5: Open the umbrella draft PR** (`gh pr create --draft`, base `main`) with one sub-PR per task, after the user consents to the push.

---

## Self-review

- **Spec coverage:** lookup order (Task 1), setup reading (Task 2), docs citing paths (Task 3), capability wording plus single mapping doc (Task 4), hook seam and contract doc (Task 5), superpowers dependency (Task 6), packaging note (Task 7). All five design sub-PRs map to a task.
- **Types:** `leo_instruction_files`, `find_instructions_file`, `leo_hook_field` and `leo_hook_command` are named identically wherever used.
- **Left to the builder (per spec):** the `-ef` versus `readlink` choice in Task 1, the exact helper shape in Task 5, capability phrase wording beyond the three listed.
- **Known gap:** Task 4's file count comes from a grep of file matches, so the real edit count may be larger; the ratchet test lists every miss.
