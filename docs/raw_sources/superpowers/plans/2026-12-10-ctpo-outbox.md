# ctpo outbox Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** `leo-ctpo` is the only caller of the adapters: roles get outside data in their brief, return requested outside changes in their report, and `leo-ctpo` decides, applies and logs them.

**Architecture:** The rule lives in one new reference of the `routing` skill (`leo-shared-routing`), which `leo-ctpo` already loads; the agent file only gains a pointer. Role skills keep naming the port alias and describe the outside step in two modes (dispatched: write a request; direct in the main session: call the port as today). One new test case enforces the pieces.

**Tech Stack:** Markdown skills and agents, bash test cases under `tests/cases/`, `tests/run.sh`.

**Spec:** `docs/raw_sources/superpowers/specs/2026-12-10-ctpo-outbox-design.md`

## Global Constraints
- Registry rules: role plugins and `leo-ctpo` name port aliases only (`tracker`, `support-inbox`, `error-monitor`), never `leo-adapters` or an `mcp__` tool; `leo-adapters` stays independent.
- Section names are exactly `Outside data` (brief) and `Outside requests` (report); log name `Outside writes`.
- Unusual requests that prompt the person: any delete, more than 5 changes in one run, a target the brief did not name, a port with no adapter.
- `plugins/leo-ctpo/agents/leo-ctpo.md` stays under its size budget (now 9666 bytes; do not grow it by more than one line).
- Every changed plugin bumps a patch version in `plugin.json`, `.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json`; `leo-ctpo` and `leo-shared` minor. CHANGELOG entry. `bash tests/run.sh` ends `failed: 0`.

## Review Focus
- A role skill run directly by the person (no `leo-ctpo`) must still reach the port: test that each of the three skills keeps the direct-use sentence.
- A request that targets something the brief did not name must prompt, not apply: the reference states it as a rule and the test greps for it.
- A dispatched agent that returns no `Outside requests` section when it has none: the reference says "write `none`", test greps for it.
- A role agent file gaining an `mcp__` tool later: the new test fails on it.
- The `Reports to` line of an agent that makes requests still reads as before: test 35 keeps passing.

---

### Task 1: The rule, in the routing skill and the agent

**Files:**
- Create: `plugins/leo-shared/skills/leo-shared-routing/references/outside-requests.md`
- Modify: `plugins/leo-shared/skills/leo-shared-routing/SKILL.md` (list the new reference)
- Modify: `plugins/leo-ctpo/agents/leo-ctpo.md` (one line in step 3)
- Test: `tests/cases/36-outside-requests.sh`

**Interfaces:**
- Produces: the reference file with sections `## Brief`, `## Report`, `## Apply`, `## Ask the person`, `## Log`; later tasks and the test rely on the exact strings `Outside data`, `Outside requests`, `Outside writes`, `none`.

- [ ] **Step 1: Write the failing test** `tests/cases/36-outside-requests.sh` with checks: the reference exists and contains `Outside data`, `Outside requests`, `Outside writes`, `delete`, `more than 5`, `the brief did not name`, `none`; the agent file mentions `outside-requests`; `plugins/leo-ctpo/agents/leo-ctpo.md` is under the size budget.
- [ ] **Step 2: Run** `bash tests/run.sh 2>&1 | grep -A3 "outside"` and expect FAIL lines.
- [ ] **Step 3: Write the reference** from design sections 1 to 4: what `leo-ctpo` puts in `Outside data` (the issue or conversation read through the port, read operations only), the `Outside requests` line format (`port | operation | target | content | reason`), the apply step (only writes the brief allowed, through the adapter), the four unusual cases that go to the person via ask-user naming the requesting agent, and the `Outside writes` log (agent, operation, target, outcome) in the final report.
- [ ] **Step 4: Add one line** to step 3 of `leo-ctpo.md`: outside data and outside requests follow `references/outside-requests.md` of the `routing` dependency; add the reference to the list in `leo-shared-routing/SKILL.md`.
- [ ] **Step 5: Run** the suite; expect the new checks PASS and `leo-ctpo.md` under budget.
- [ ] **Step 6: Commit** `git add` the four files, message `feat: outside-requests rule in routing`.

### Task 2: Role skills use two modes

**Files:**
- Modify: `plugins/leo-product/skills/leo-product-pm-create-tracker-issue/SKILL.md`
- Modify: `plugins/leo-product/skills/leo-product-pm-prd-to-tracker-work/SKILL.md`
- Modify: `plugins/leo-prod-ops/skills/leo-prod-ops-write-support-articles/SKILL.md`
- Test: `tests/cases/36-outside-requests.sh`

**Interfaces:**
- Consumes: the section names from Task 1.
- Produces: in each skill, one `Outside step` paragraph: "Dispatched by `leo-ctpo` or the hub: read the `Outside data` of the brief and list changes under `Outside requests`; do not call the port. Run directly in the main session: call the `<alias>` dependency as before." with the skill's own alias.

- [ ] **Step 1: Extend the test**: each of the three skills contains `Outside requests` and `main session`, and still contains its alias phrase (`tracker` or `support-inbox`).
- [ ] **Step 2: Run** and expect FAIL for the three skills.
- [ ] **Step 3: Add the paragraph** to each skill, right after its prerequisite section, using its own alias; keep every existing operation name.
- [ ] **Step 4: Run** the suite; expect PASS and size budgets intact.
- [ ] **Step 5: Commit** the three skills and the test, message `feat: role skills hand outside changes up`.

### Task 3: Permissions test, agents, docs, versions

**Files:**
- Modify: `tests/cases/36-outside-requests.sh`
- Modify: `plugins/leo-product/agents/leo-pm.md`, `plugins/leo-prod-ops/agents/*.md` (the agent that runs the support skill): add to the `Reports to` line "include `Outside requests` when you want an outside change"
- Modify: `docs/raw_sources/adapters.md` (new section "Who calls an adapter"), `CHANGELOG.md`, plugin versions in the three manifest places for `leo-ctpo`, `leo-shared`, `leo-product`, `leo-prod-ops`

**Interfaces:**
- Consumes: Task 1 and 2 strings.

- [ ] **Step 1: Add to the test**: no agent file outside `leo-ctpo` has `mcp__` in its `tools:` line; no `SKILL.md` outside `leo-adapters` has `allowed-tools` naming `mcp__`; each agent edited in this task contains `Outside requests`.
- [ ] **Step 2: Run** and expect the agent-line checks to FAIL, the others PASS.
- [ ] **Step 3: Edit** the two agents' `Reports to` lines (keep the line starting `**Reports to:**` so test 35 passes).
- [ ] **Step 4: Write** the adapters doc section (design section 4 to 6 in plain words) and the CHANGELOG entry; bump versions.
- [ ] **Step 5: Run** `bash tests/run.sh`; expect `failed: 0`.
- [ ] **Step 6: Commit** with explicit paths, push, open a draft PR from branch `ctpo-outbox`.

## Self-review
- Spec coverage: brief (T1), report (T1, T2, T3), apply (T1), who is asked (T1), permissions (T3 test), direct use (T2), changes list (T1 to T3). No gap.
- Names consistent: `Outside data`, `Outside requests`, `Outside writes` used identically in all tasks.
- Proportion: three tasks, no code bodies beyond what the signatures and tests fix.
