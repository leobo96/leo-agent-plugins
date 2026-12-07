# Skills stress test, 2026-11-30

Report only. No skill was edited. Plugin version 0.2.3, 48 skills, 6 agents, 26 commands.

## Coverage (what was and was not read)

- **Read in full:** `rules/leo-core.md`, `rules/leo-personal-claude.md`, `leo-coding-principles`, `leo-agent-behavior-rules`.
- **Read in part:** `leo-typescript-rules` (comments), `leo-git-flow-release`, `leo-orchestrator`, `leo-superpowers-stand-ins`, `leo-test-writing-conventions`, `leo-zod-schema-rules`, `leo-ship-feature-pr`.
- **Mechanical only (script or grep, no semantic read):** the other ~38 skills, the commands and the biome plugins.
- A no-fan-out budget was chosen, so the semantic pass is a sample, not a full audit. The 38 unread skills may hold more conflicts.

## A. Internal conflicts (fix first)

| # | Conflict | Locations | Fix |
|---|---|---|---|
| C1 | **Spec and plan location and commit status: three answers.** "Save specs to `.docs/spec/` (committed) and plans to `.docs/plans-local/` (gitignored)" vs "Never commit plan/spec/design markdown; skip any skill step that says to" vs the fallback writes `.docs/plans/YYYY-MM-DD-<topic>-design.md` and `-plan.md`. | `leo-coding-principles` L31, `leo-agent-behavior-rules` "Output and documents", `leo-superpowers-stand-ins` §1 and §2 | Pick one. Specs: committed or not. Plans: `.docs/plans-local/`. Make the other two point at it. |
| C2 | **Comment rule contradicts itself, inside one section.** L11 counts "an invariant, workaround or bug ref that must travel with the code" as a justified comment, while L22 says "Rationale, current state, numbers and workarounds go stale" so skip. Also "Comment every non-obvious side effect, with the why" (L12) and "a non-default timeout carries a one-line comment with the WHY" (`leo-test-writing-conventions` L58) vs L22. | `leo-typescript-rules` L11, L12, L22; `leo-test-writing-conventions` L58 | Add the tie-break: a why that names a live constraint is kept; a why that records a number or current state is skipped. |
| C3 | **Comment scope.** "Comment non-obvious business rules concisely" has no line limit and no zero-by-default. Core says max 2 lines. | `leo-coding-principles` "Code style" vs `rules/leo-core.md` | Delete the engineering-principles bullet; it is covered by `leo-typescript-rules`. |
| C4 | **Abstraction threshold.** Core: "Abstract only with 3+ production consumers." Engineering principles: "A chain that repeats or grows is a missing object" (no numeric threshold), and "Prefer OO for core domain concepts ... model them as classes". | `rules/leo-core.md` vs `leo-coding-principles` "Abstract as an object" and "Object-oriented design" | State that the 3+ rule governs helpers and wrappers; classes for domain concepts are exempt only when they own state or a boundary. |
| C5 | **Proactive vs wait-for-go, gates restated in several wordings.** "Be proactive: do the obvious next step ... ask only for destructive or outward-facing actions" and "Treat a decision as go" vs "Plan before code ... wait for go" and "Report, then wait for the go-ahead" on bugs. | `leo-coding-principles`, `rules/leo-personal-claude.md`, `rules/leo-core.md`, `leo-agent-behavior-rules` | A gates list already exists in `leo-agent-behavior-rules` "Working with requests" (plan go, merge or push to a shared branch, report-then-wait on bugs). Point the other places at it instead of restating. |
| C6 | **Stale test suite.** `tests/run.sh` fails 2 checks on a clean `main` (249 passed): it expects the test-invocation guard to block Playwright without a worker flag, but that block is commented out ("Worker limit disabled by Leo"). `leo-test-writing-conventions` now says workers go through `E2E_WORKERS`. | `tests/run.sh` L200-201, `scripts/leo-guard-test-invocation.sh` | Delete the two checks and the commented block. |

## B. Dead and drifted references

1. **The plugin is BEHIND the unscoped copies (the `~/.claude` copies are newer).** `~/.claude/skills/leo-design-critique-review/SKILL.md` (Nov 28 17:50) has rules 9, 10 and 11 (canvas lanes, overlay stacking, one state one fixture) that the plugin copy (Nov 27) lacks; `leo-design-critique-review` has the matching extra rules 9-11 in `~/.claude`. Everything else in both skill folders is identical (`diff -rq` shows only SKILL.md differs, one hunk each). Do NOT delete the `~/.claude` copies first: port the hunks into the plugin, then remove them. The session lists both `X` and `leo:X`, so until then the two versions give different reviews.
2. `~/.claude/commands/leo-prod-error-triage.md` is the old Plannix-hardcoded version (`staging`, `Connection 3`); the plugin version is the generic one. Here the `~/.claude` copy is the stale one. Delete it.
3. **The plannix repo's vendored plugin copy is drifted too.** `/Users/leobo/Desktop/Repos/plannix/.agents/plugins/leo-coding-harness/skills` lacks about 20 skills (all design skills, `leo-agent-behavior-rules`, `leo-install-prerequisites`, `leo-repo-declutter-cleanup` and others) and differs in `leo-serverless-backend`, `leo-ddd-cqrs-backend`, `leo-coding-principles`, `leo-git-flow-release` (+ `references/branches-and-merges.md`), `leo-ship-feature-pr`, `leo-ui-copy-storybook` and `leo-test-writing-conventions`. Plannix `.claude/skills/*` symlinks point into it, so Plannix sessions read the older rules. Not diffed line by line.
3. `/guidelines-opportunity` is recommended in `leo-coding-principles` L94 and exists nowhere in this repo or `~/.claude`. Remove the bullet or ship the command.
4. `leo-test-suite-audit` cites `leo-test-writing-conventions references/layers-and-e2e.md` (exists, OK) but its own `references/classifier-brief.md` is not linked from SKILL.md.
5. `leo-test-writing-conventions` L80 points at `leo-debug-bug-fix-verification references/verify-before-asserting.md` (exists). The dead-link script flagged it only because it looked in the wrong folder; no action.
6. `leo-design-ui-review` still says "keep running `leo-reviewer`, `leo-px-fe-audit` and `px-ui-done`" until a mapping is done. `leo-px-fe-audit` and `px-ui-done` live in the plannix repo; the migration is unfinished.
7. `leo-agent-behavior-rules` names skills `parallel-agent-dispatch` and `unattended-workflows` without the `leo-` prefix (L40, L41). The prefix-based dead-ref scan cannot see them.
8. `leo-ship-feature-pr` reads `/Users/leobo/Desktop/Repos/plannix/.agents/skills/linear-planning/references/team-conventions.md` (absolute personal path) at L344.
9. `leo-ddd-cqrs-backend` points at `.claude/plans/leo-pillar-entities-spec.md`, a plan file that is not in this repo.
10. The README still lists pre-0.2.0 names in the migration notes (intentional, tagged renames-skip).

## C. Inefficiencies

1. **Blank descriptions in the session skill list (cause unconfirmed).** All 48 SKILL.md descriptions are present, single-line and under 600 characters, yet about 25 leo skills from `leo-prd-to-tracker-work` onward show with a name and no description in the session list. Length is not the cause: `leo-zod-schema-rules` (217 chars) is blank while `leo-design-critique-review` (568) and `leo-design-critique-review` (430) display fully, and `leo-capture-session-learnings` shows its text in the middle of the blank run. A blank entry may trigger on name only. Next step: run `/skill-doctor` or ask the claude-code-guide agent. Three commands (`leo-ci-wait`, `leo-pr-hygiene-gate`, `leo-cfn-export-removal`) are absent from the list because they set `disable-model-invocation: true`, which is expected.
2. **Verbatim duplication of the same rule in 3 to 6 files.**
   - "Plan before code / 5 bullets / small = one module, at most 3 files": `rules/leo-core.md`, `rules/leo-personal-claude.md`, `leo-coding-principles`, `leo-orchestrator`, `leo-agent-behavior-rules`, `leo-superpowers-stand-ins`.
   - Git safety block (absolute paths, no `git add -A`, no `git stash`): `leo-core`, `leo-personal-claude`, `leo-git-flow-release`, `leo-ship-feature-pr`, `leo-repo-declutter-cleanup`.
   - "No feature flags": `leo-core`, `leo-personal-claude`, `leo-coding-principles`, `leo-coder-spec-driven`.
   - "Ask with AskUserQuestion": 7 times inside `leo-coding-principles` alone, plus `leo-core` and your global CLAUDE.md.
   Fix: one home per rule (the always-loaded core), skills point to it. Drift risk is already real (C2, C5).
3. **Agent preload cost.** `leo-backend-coder` loads about 62 KB of skills before its first token, `leo-frontend-coder` about 43 KB, `leo-fullstack-coder` about 39 KB, `leo-reviewer` about 30 KB. `leo-test-writing-conventions` (16 KB) is preloaded by three coders and `leo-typescript-rules` by four agents. Fix: preload `leo-coder-spec-driven` plus the matching stack skill only, load `leo-test-writing-conventions` when the brief includes tests.
4. **Oversized bodies that should split into `references/`:** `leo-ship-feature-pr` 26 KB, `leo-test-suite-audit` 24 KB (has its own references but still 24 KB), `leo-test-writing-conventions` 16 KB, `leo-coding-principles` 13.6 KB (also has references), `leo-git-flow-release` 13.3 KB. `leo-orchestrator` agent is 16.7 KB and is read in full on every dispatch.
5. **Always-on cost.** `leo-core` (2.6 KB) ends with "Load skills `leo-coding-principles`, `leo-debug-bug-fix-verification`, `leo-git-flow-release`", which together are about 33 KB. If the model follows it every session, the always-loaded layer is 12x larger than its stated 1.8 KB. The README says "~1.8KB" but the file is 2,655 bytes: stale number.
6. **Engineering principles is a catch-all.** It holds worktree setup, tracker bulk-change rules, logging levels, npm export barrels and umbrella-PR policy under "Working agreement". Several belong in `leo-git-flow-release` or `leo-monorepo-health-check`, which cuts a skill that triggers on "planning a feature" down to what that trigger needs.

## D. Trigger collisions (descriptions)

1. Review: `leo-design-critique-review`, `leo-design-canvas-review`, `leo-design-ui-review`, `leo-design-critique-review`, `leo-convention-audit`, `leo-convention-audit` (command) and the `leo-reviewer` agent all fire on "review the UI/diff".
2. Debug and verify: `leo-debug-bug-fix-verification` vs `superpowers:systematic-debugging` vs `superpowers:verification-before-completion`; the fallback skill says to prefer superpowers, the core says to load the leo one.
3. Git: `leo-git-flow-release` vs `leo-ship-feature-pr` vs `leo-rebase-pr-stack` vs `leo-persisted-schema-migration` vs `superpowers:finishing-a-development-branch` vs `superpowers:using-git-worktrees`.
4. Testing: `leo-test-writing-conventions`, `leo-test-suite-audit` (`tests/run.sh` allow-lists a "v2 test-strategy variant" description prefix, a leftover that suggests a v1/v2 pair once existed), `leo-test-suite-audit`, `leo-test-suite-audit`.
5. Triage: `leo-capture-session-learnings`, `leo-capture-session-learnings`, `leo-repo-declutter-cleanup`.

## E. Eval exploration

### What exists
- Two skills have eval material: `leo-design-critique-review` (4 cases with graders, answer keys, `feedback.jsonl`) and `leo-design-critique-review` (`feedback.jsonl` only, no cases).
- `plugin.json` has no `experimental.evals`, and `claude plugin eval` looks for `evals/` at the plugin root. The existing cases sit under `skills/<skill>/evals/`, so a root run finds none. Two layouts, Leo's choice: (a) root `evals/<skill>/<case>/`, tagged by skill, run with `--tag`; (b) `--eval-dir skills` (or `experimental.evals: "skills"`), which per the help globs `**/case.yaml` below that directory and should pick up the existing design-review cases without moving them, with results landing in `skills/results/`. (b) is unverified.
- **Scoring caveat for tier 1:** under the default with/without ablation, `tool_used: Skill` graders are "plugin-fired indicators, not part of the score", so a trigger-only case has no score and `--threshold` does nothing for it. Run tier 1 with `--ablation none` or add a scored grader. How to assert "skill NOT used" for near-miss cases is unconfirmed; ask the claude-code-guide agent for grader syntax before scaffolding.
- CLI facts (from `claude plugin eval --help`): cases are `case.yaml` or `prompt.md` + `graders/*.md`; 3 runs per case by default; ablation runs a no-plugin baseline and reports the delta; `tool_used: Skill` graders count as "plugin fired" indicators; `--max-cost-usd` caps spend; `claude plugin eval init <name>` scaffolds via an interview. Runs are billed, so nothing was run.

### Four tiers for the 48 skills

| Tier | Method | Skills | Cases |
|---|---|---|---|
| 1. Trigger | Positive prompt plus a near-miss prompt; grader `tool_used: Skill` | All 48 (the commands too) | 2 per skill, about 100 short cases. Cheapest, and it measures the blank-description issue (section C, item 1) directly. |
| 2. Behavior on fixture | Give a bad file, grade the fix. Reuse `biome-plugins/__fixtures__/*/bad.ts` as inputs | `leo-typescript-rules`, `leo-zod-schema-rules`, `leo-react-component-rules`, `leo-frontend-api-layer`, `leo-ddd-cqrs-backend`, `leo-serverless-backend`, `leo-test-writing-conventions`, `leo-ui-copy-storybook` | 2 to 3 per skill. 40 fixtures already exist. |
| 3. Seeded defect plus clean control | Copy the `leo-design-critique-review` pattern: known defects (recall, severity) and a clean input (precision) | `leo-design-critique-review`, `leo-design-ui-review`, `leo-design-canvas-review`, `leo-design-critique-review`, `leo-convention-audit`, `leo-test-suite-audit`, `leo-reviewer` agent, `leo-codemod-reviewer` agent | 2 per skill. |
| 4. Conflict probes | One prompt that sits on a known conflict from section A and a grader for each side | C1, C2, C4, C5 | 4 cases. Proves a fix removed the conflict. |
| Skip or mock | Side effects (AWS, Sentry, Linear, git push, stage wipe) | `leo-ship-feature-pr`, `leo-branch-promotion-pr`, `leo-full-wipe-stage`, `leo-production-hotfix`, `leo-px-sentry-*`, `leo-prd-to-tracker-work`, `leo-write-support-articles` | Trigger case only; run the rest against a dry-run fixture repo if ever. |

### Metrics to record per run
Trigger rate on positives, false-trigger rate on near-misses, ablation delta (with vs without plugin), fixture pass rate, recall, precision on the clean control, score spread over 3 runs (target 6 points or less), cost per case.

### Suggested order and cost
1. Tier 4 conflict probes (4 cases, about 10 minutes of runs): confirms C1, C2, C4, C5 behave as the audit says.
2. Tier 1 trigger evals for the 12 skills most likely to collide (section D): about 24 short cases.
3. One tier 2 and one tier 3 example, then decide whether to scale.
Run with `claude plugin eval . --tag <skill> --max-cost-usd <cap> --threshold 0.8` after Leo approves a cap.

## F. Agents and skills: trim and consolidation pass (second look)

Read in full: the 4 small agents, `leo-reviewer`, `leo-coder-spec-driven`. Verified by grep: the duplicated text and the conflict below.

### F1. Conflict (fix first)
- **Do coders run Playwright specs?** `README.md` L46 and `leo-coder-spec-driven` L22 say "coders never run Playwright / a Playwright spec is the exception: coders never run it". `leo-frontend-coder`, `leo-fullstack-coder`, `leo-coder-spec-driven` "UI specs" and `leo-test-writing-conventions` say "run each spec you wrote or changed, one file at a time, at most 2 workers, without asking". The coder report format then says "specs written or changed (not run)". Pick one (the second is the current practice); fix the README line, the red-first exception and the report line.

### F2. Duplicated text between agents and `leo-coder-spec-driven` (which calls itself "the only home of the check commands")
1. "Run the specs you wrote or changed, one spec at a time, at most 2 workers" appears in 5 files: `leo-frontend-coder`, `leo-fullstack-coder`, `leo-orchestrator`, `leo-coder-spec-driven` (twice) and `leo-test-writing-conventions`.
2. "Checks: only the commands in coder-workflow, one after another, in the foreground" is restated in all 3 coders. "Kill any dev server by PID" is in 2 coders and in the workflow.
3. The report format is restated in each coder although `leo-coder-spec-driven` owns it ("Report, in this order").
4. `leo-coder-spec-driven` holds orchestrator-level rules a coder cannot act on: "when the next chunk of a multi-PR plan is specified, start it while CI runs" (also in `leo-git-flow-release`) and "the whole-branch final review is the load-bearing gate". Coders never dispatch, branch or watch CI. Move to the orchestrator or git skill.
5. `leo-frontend-coder` and `leo-fullstack-coder` share 5 near-identical bullets (UI tests, specs, kill servers, checks, report).

### F3. Preload cost versus what the agent needs
| Agent | Preload today | Needed up front |
|---|---|---|
| `leo-backend-coder` | 62 KB (6 skills) | `leo-coder-spec-driven` + `leo-typescript-rules` + one stack skill |
| `leo-frontend-coder` | 43 KB (4 skills; 6 more on demand) | same, `leo-test-writing-conventions` only when the brief has tests |
| `leo-fullstack-coder` | 39 KB (3 skills) | already uses on-demand loading for stacks |
| `leo-reviewer` | 30 KB (2 skills) | `leo-coding-principles` (11.8 KB) is preloaded but the one rule it needs, the forwarder sweep, is already written inline in the agent |
`leo-test-writing-conventions` (16 KB) is preloaded by all 3 coders; `leo-typescript-rules` by 4 agents.

### F4. `leo-reviewer` repeats the skills it also loads
The Backend checklist (items 3, 5, 6, 7) restates `leo-zod-schema-rules` and `leo-ddd-cqrs-backend`, which the reviewer loads for backend diffs. The Copy checklist overlaps `leo-ui-copy-storybook`. "E2E coverage" is orchestrator work (it ends with a run proposal the orchestrator asks the user about). Replace the restated items with "apply the loaded skill's rules" plus the checks only the reviewer does (forwarder sweep, rename grep, UNVERIFIED list).

### F5. Review surfaces that overlap
Six reviewers fire on "review this diff or UI": `leo-reviewer` (agent), `leo-convention-audit` (skill), `leo-design-critique-review`, `leo-design-ui-review`, `leo-design-canvas-review` and the `leo-convention-audit` and `leo-convention-audit` commands. `leo-design-ui-review` still says "keep running leo-reviewer, `leo-px-fe-audit` and `px-ui-done` until the mapping is done"; the migration is unfinished.

### F6. Design family
- `leo-design-critique-review` (18 KB) and `leo-design-critique-review` (10 KB) carry the same canvas-lane and fork text ("Lanes sit side by side" / "Lanes must sit side by side"). The completeness skill should point to the review's rule, as its rules 10 and 11 already do.
- Six design skills total 45 KB of SKILL.md. The three small ones (`designer` 2.3 KB, `canvas-review` 2.4 KB, `ui-review` 2.0 KB) are thin wrappers over `leo-design-corpus` and `leo-design-critique-review`.

### F7. Tiny skills that could fold in (low value, each costs a listing line every turn)
`leo-agent-behavior-rules` (0.8 KB), `leo-parallel-agent-dispatch` (1.5 KB) into `leo-agent-behavior-rules` `references/` (it already points to both); `leo-persisted-schema-migration` (1.5 KB) into `leo-git-flow-release`; `leo-preflight-checks` and `leo-e2e-spec-drift` into `leo-ship-feature-pr` `references/`; `leo-app-routing-rules` (1.3 KB) into `leo-react-component-rules`; `leo-agent-behavior-rules` (1.6 KB) into `leo-capture-session-learnings`. Saves 7 listing lines, about 500 tokens a turn, but breaks every reference that names them, so do it last.

### F8. Recommendation, in order
1. Fix F1 (conflict). About 15 minutes.
2. F2 + F3 for the coders: one change that moves shared text into `leo-coder-spec-driven`, trims each agent to its few unique lines, and makes stack skills on-demand (the `leo-fullstack-coder` pattern). Biggest saving: about 20-35 KB less preload per coder.
3. F4: trim `leo-reviewer` and drop its `leo-coding-principles` preload.
4. F6: dedupe the two design skills.
5. F5 and F7 only after an eval shows the merged skills still trigger. An option for F3: merge `leo-backend-coder` and `leo-frontend-coder` into one `leo-coder`; skipped here because repos name those agents in their `## Orchestrator` Routing key, so a rename breaks them.
