# Skill Reorganization Proposal (SKILL.md-focused)

Based on reading all 74 SKILL.md files line by line. Delegation to references is substantially complete; this proposal reorganizes skills by what their SKILL.md says they do (human-descriptive names), grouped into ≤20 clusters biased towards minimum.

## Delegation status (policy/exec pattern)

| Status | Count | Details |
|--------|-------|---------|
| Delegates to `references/` | ~60 skills | SKILL.md = policy; `references/*.md` = mechanics |
| Self-contained (no refs needed) | ~10 skills | Small skills where inline content IS the policy |
| Vendored third-party | 3 commands | `tech-resume-optimizer`, `resume-ats-optimizer`, `cover-letter-generator` — self-contained reference guides, `disable-model-invocation: true` |

No further delegation work is needed. All skills follow the policy/exec pattern: SKILL.md carries what must be true; `references/*.md` and `scripts/*.py` carry how to execute.

---

## Cluster 1 — `leo-core-plugin` (infrastructure + shared cross-role skills)

Role: infrastructure. Lives at `plugins/leo-core-plugin/skills/`

| SKILL.md name | Folder name | What it does (from SKILL.md description) |
|--------------|-------------|------------------------------------------|
| `leo-repo-concepts` | `leo-repo-concepts` | Repo-specific concept vocabulary (Base branch, Tracker, Typecheck command, policy keys). Never products. |
| `leo-typescript-rules` | `leo-typescript-rules` | TypeScript naming/typing: comments, naming data, constants, money, nullish, collections. |
| `leo-agent-behavior-rules` | `leo-agent-behavior-rules` | Agent working style: token discipline, request conduct, output format, subagents, scheduled work. |
| `leo-skill-discovery-installer` | `leo-skill-discovery-installer` | Find and install skills from open agent skills ecosystem (`npx skills`). |

Plus infrastructure folders (not skills): `hooks/`, `rules/`, `agents/`, `bin/`, `settings/`, `prereqs/`, `biome-plugins/`, `evals/`.

---

## Cluster 2 — `leo-commands` (user-only commands, `disable-model-invocation: true`)

Role: commands. Lives at `plugins/leo-commands/commands/`

| SKILL.md name | Folder name | What it does |
|--------------|-------------|--------------|
| `leo-add-coding-rule` | `leo-add-coding-rule` | Add a coding rule as one bullet to a skill; dry-run, edit plugin + repo copy, never commits. |
| `leo-merge-base-to-integration` | `leo-merge-base-to-integration` | Back-port base branch into integration branch (real merge commit, temp worktree). |
| `leo-curate-knowledge-wiki` | `leo-curate-knowledge-wiki` | Curate LLM wiki from raw sources; propose changes for human approval, never auto-write. |
| `leo-find-enforcement-opportunities` | `leo-find-enforcement-opportunities` | Find skill rules a Grit lint rule or hook could enforce; report-only, writes nothing. |
| `leo-write-handoff-note` | `leo-write-handoff-note` | Write handoff note for human teammate taking over work; TL;DR, done, risks, open items, verify, gotchas. |
| `leo-production-hotfix` | `leo-production-hotfix` | Hotfix straight to base branch; branch from base, open draft PR, back-port. |
| `leo-scaffold-backend-module` | `leo-scaffold-backend-module` | Scaffold new backend module (gen:module) or event-sourced subdomain (gen:es-module). |
| `leo-pr-hygiene-gate` | `leo-pr-hygiene-gate` | Pre-PR hygiene gate: typecheck, lint, dead-code, git state, reviewer pass, PR body checks; report-only. |
| `leo-branch-promotion-pr` | `leo-branch-promotion-pr` | Open promotion draft PR between long-lived branches; changelog by tracker issue; verify release deploy. |
| `leo-ship-feature-pr-feature-pr` | `leo-ship-feature-pr-feature-pr` | Ship feature PR end to end: open PR, local gates, squash-merge, cleanup, back-port, promotion PR, tracker docs. |
| `leo-sst-stage-ops` | `leo-sst-stage-ops` | SST ops: remove CloudFormation export, fix missing/unbound secret, wipe SST stage. |
| `leo-capture-session-learnings` | `leo-capture-session-learnings` | Reflect on session, update notes/memory, route items to home (CLAUDE.md, personal memory, product doc). |
| `leo-rank-next-actions` | `leo-rank-next-actions` | Report what's next: open PRs, runs, worktrees, rank at most 5 next actions, or print progress bar. |

---

## Cluster 3 — `leo-coder-skills` (all coding — backend, frontend, shared)

Role: coder. Lives at `plugins/leo-coder-skills/skills/`

### Backend coding

| SKILL.md name | Folder name | What it does |
|--------------|-------------|--------------|
| `leo-serverless-backend` | `leo-serverless-backend` | AWS Lambda entry points, SST stacks/env, Hono routes, DynamoDB repos. Backend glue rules. |
| `leo-ddd-cqrs-backend` | `leo-ddd-cqrs-backend` | DDD/CQRS/FCIS backend: module boundaries, aggregates, repos, DI, command/query handlers, engines. |
| `leo-debug-bug-fix-verification` | `leo-debug-bug-fix-verification` | Find root cause of bugs/failing tests, prove fix before claiming done. Falls back to systematic debugging. |
| `leo-persisted-schema-migration` | `leo-persisted-schema-migration` | Change persisted row shape, multi-PR safe deploy with heal/classify/close-out steps. |

### Frontend coding

| SKILL.md name | Folder name | What it does |
|--------------|-------------|--------------|
| `leo-frontend-api-layer` | `leo-frontend-api-layer` | TanStack Query hooks, cache keys, optimistic mutations, react-hook-form naming, frontend error reporting. |
| `leo-satellite-app-handoff` | `leo-satellite-app-handoff` | Link satellite app to main app: stage addresses, env, sign-in redirect, backend origin, hand-off link. |
| `leo-react-component-rules` | `leo-react-component-rules` | React 19 + TypeScript + Tailwind: components, pages, containers/presentational, forms, contexts, tokens. |
| `leo-app-routing-rules` | `leo-app-routing-rules` | Routing: TanStack Router route trees, layout guards, typed navigation, link wrapper, Next.js Pages Router. |
| `leo-ui-copy-storybook` | `leo-ui-copy-storybook` | Storybook stories, copy/i18n glossary, shadcn primitive wrappers. No hardcoded user-facing strings. |

### Shared coding

| SKILL.md name | Folder name | What it does |
|--------------|-------------|--------------|
| `leo-install-prerequisites` | `leo-install-prerequisites` | Install missing repo prerequisites from templates; list first, never overwrite. |
| `leo-extract-shared-ui-components` | `leo-extract-shared-ui-components` | Extract reusable components/design tokens from app; setup new library or audit existing. |
| `leo-create-tracker-issue` | `leo-create-tracker-issue` | Author tracker issue in two parts (engineer + agent context); Linear MCP support. |
| `leo-start-dev-servers` | `leo-start-dev-servers` | Start dev servers and Storybook for a worktree; env files, preflight, port management. |
| `leo-coding-principles` | `leo-coding-principles` | OOP, architecture, simplicity, surgical-change rules. Design classes/layers, abstraction decisions. |
| `leo-git-flow-release` | `leo-git-flow-release` | Git branching, rebasing, force-push, PRs, releases, worktrees, consent for shared branches. |
| `leo-preflight-checks-checks` | `leo-preflight-checks-checks` | Report-only checks before tickets/hotfixes: overlap, base freshness, cloud account, ownership, tracker. |
| `leo-rebase-pr-stack` | `leo-rebase-pr-stack` | Rebase PR with other PRs stacked on it; retarget branch to another base; safe order, recovery. |
| `leo-shell-command-safety` | `leo-shell-command-safety` | Shell safety: destructive/background commands, builds, hook scripts, env/secret files, bulk rewrites. |
| `leo-superpowers-stand-ins` | `leo-superpowers-stand-ins` | Stand-ins when superpowers skills absent: brainstorm, plans, implement, review, receive review, finish, write skills. |
| `leo-write-support-articles` | `leo-write-support-articles` | Write support-center articles for AI inbox deflection; evidence-based, one use case per article. |
| `leo-write-team-messages` | `leo-write-team-messages` | Draft team channel messages and email copy; no intro line, thread title format, no closing pleasantry. |
| `leo-zod-schema-rules` | `leo-zod-schema-rules` | Zod schema conventions: Base/Read pair, optional vs nullable, Required/Clearable/Stated split, command derivation. |

---

## Cluster 4 — `leo-designer-skills` (all design)

Role: designer. Lives at `plugins/leo-designer-skills/skills/`

| SKILL.md name | Folder name | What it does |
|--------------|-------------|--------------|
| `leo-design-canvas-spec` | `leo-design-canvas-spec` | Design canvas component spec: slots, props, responsive behavior, variants, edge cases, accessibility. Outputs design doc, never code. |
| `leo-ui-motion-rules` | `leo-ui-motion-rules` | UI animation and interaction feel: should-it-animate, easing/duration, component details, performance, reduced motion. |
| `leo-design-critique-review` | `leo-design-critique-review` | Design review/critique/UI QA: three lenses (rendered, usability, code), scoring, P0/P1/P2/P3 severity, fix loop. |
| `leo-user-journey-flow-design` | `leo-user-journey-flow-design` | Design interaction flow spec: trigger, states, transitions, edge cases, completion, accessibility. Outputs flow spec, never code. |
| `leo-ui-prototype-design` | `leo-ui-prototype-design` | Prototype feature as canvas artifact for team alignment; extract requirements, resolve contradictions, grill, anchor on design system. |
| `leo-ux-rules` | `leo-ux-rules` | UX interaction standards: entity lists, empty states, destructive actions, forms/validation, gated actions, scroll-spy, design taste. |

---

## Cluster 5 — `leo-reviewer-skills` (all reviewer/audit)

Role: reviewer. Lives at `plugins/leo-reviewer-skills/skills/`

| SKILL.md name | Folder name | What it does |
|--------------|-------------|--------------|
| `leo-session-prompt-audit` | `leo-session-prompt-audit` | Audit session logs for repeated prompts; find options accepted every time, propose silent defaults. |
| `leo-convention-audit` | `leo-convention-audit` | Audit git diff against committed conventions; report violations as file:line with suggested fix. |
| `leo-repo-declutter-cleanup` | `leo-repo-declutter-cleanup` | Repo hygiene: branches/worktrees, dead code/deps, stale comments, Claude setup + memory. |
| `leo-ci-failure-fixer` | `leo-ci-failure-fixer` | Diagnose and fix red CI in parallel; root-cause every failure, fix only new failures, verify on CI only. |
| `leo-frontend-load-speed` | `leo-frontend-load-speed` | Frontend perceived speed: loading states, prefetching, optimistic updates, server data flow. |
| `leo-monorepo-health-check` | `leo-monorepo-health-check` | Monorepo health: typechecking, dependency resolution, lockfile conflicts, workspace exports, Biome/Grit cost. |
| `leo-test-suite-audit` | `leo-test-suite-audit` | Audit test suite: strategy, CI speed, flaky tests, import-time slowness, UI/e2e corpus scoring. |
| `leo-test-writing-conventions` | `leo-test-writing-conventions` | Write/review tests: layer rules (static→unit→UI), e2e run policy, result-over-interaction, mocks/seams. |
| `leo-analytics-tracking-audit` | `leo-analytics-tracking-audit` | Product analytics tracking: plan (questions→events), implement (fire through hook), audit (scorecard 0-10). |

---

## Cluster 6 — `leo-orchestrator-skills` (all orchestration/planning)

Role: orchestrator. Lives at `plugins/leo-orchestrator-skills/skills/`

| SKILL.md name | Folder name | What it does |
|--------------|-------------|--------------|
| `leo-prd-to-tracker-work` | `leo-prd-to-tracker-work` | Turn PRD page into tracker milestones/issues; triage project issues against page version; build handoff. |
| `leo-product-idea-to-prd` | `leo-product-idea-to-prd` | Turn product/marketing idea into PRD page with decisions tab; spec, code grounding, research, decide, communicate. |
| `leo-orchestrator-playbook-steps-steps` | `leo-orchestrator-playbook-steps-steps` | Long steps the orchestrator agent points to: tier L, e2e, CI, git, agent budget, review, tiers, plan-route-brief. |
| `leo-orchestrator-sync-personal-personal` | `leo-orchestrator-sync-personal-personal` | Layer personal orchestrator on a repo's orchestrator; find conflicts, ask resolution, save answers. |
| `leo-skill-policy-exec-refactor` | `leo-skill-policy-exec-refactor` | Refactor skills into policy/exec pattern: SKILL.md = policy, references/scripts = mechanics. Corpus audit, script extraction plan, refactor execution. |
| `leo-coder-spec-driven` | `leo-coder-spec-driven` | Spec-driven development process for coder agents: brief, research, scope, red-first, verification, git, report. |

---

## Cluster 7 — `leo-maintainer-skills` (maintainer/triage)

Role: maintainer. Lives at `plugins/leo-maintainer-skills/skills/`

| SKILL.md name | Folder name | What it does |
|--------------|-------------|--------------|
| `leo-dependabot-pr-triage` | `leo-dependabot-pr-triage` | Triaging open Dependabot PRs: verdict READY/NEEDS-WORK/BLOCK from manifest diff, pin leaks, hazards. |
| `leo-nonprod-error-triage` | `leo-nonprod-error-triage` | Triaging non-prod error-monitoring issues (staging, dev, personal); grouped by stage then category. |
| `leo-prod-error-triage` | `leo-prod-error-triage` | Triaging prod error-monitoring issues; root-cause findings, umbrella PR with sub-PRs per fix. |

---

## Cluster 8 — `leo-personal-life-plugin` (personal life tooling — unchanged)

Role: personal-life. Lives at `plugins/leo-personal-life-plugin/`

| Type | SKILL.md name | Folder name | What it does |
|------|--------------|-------------|--------------|
| Command | `leo-cover-letter-writer` | `leo-cover-letter-writer` | Write cover letter from resume + job description; personalized opening, company research, 250-400 words. |
| Command | `leo-resume-ats-optimizer` | `leo-resume-ats-optimizer` | Optimize resume for ATS: compatibility, keyword match vs JD, formatting fixes, match scores. |
| Command | `leo-tech-resume-writer` | `leo-tech-resume-writer` | Optimize tech resume for SWE/PM/Data/DevOps roles; skills sections, impact bullets, GitHub, ATS-safe formatting. |
| Skill | `leo-terminal-notion` | `leo-terminal-notion` | Notion from terminal (`ntn` CLI): read/edit pages, data sources, comments, files; setup + headless auth. |
| Skill | `leo-terminal-todoist` | `leo-terminal-todoist` | Todoist from terminal (`td` CLI): read/change tasks, projects, labels, sections, comments; setup + headless auth. |

---

## Migration plan (11 steps)

1. Rename `plugins/leo-core-plugin/` → `plugins/leo-core-plugin/`; patch its `plugin.json` name field.
2. Rename `plugins/leo-commands/` → `plugins/leo-commands/`; patch its `plugin.json` name field.
3. Merge `plugins/leo-coder-skills/`, `plugins/leo-coder-skills/`, `plugins/leo-coder-skills/` → `plugins/leo-coder-skills/`.
4. Merge `plugins/leo-designer-skills/`, `plugins/leo-designer-skills/` → `plugins/leo-designer-skills/`.
5. Rename all skill folders per the proposed-name tables above (`git mv`).
6. Patch each `SKILL.md` frontmatter `name:` field to match its new folder name.
7. Patch all cross-references between skills to use new names.
8. Update `.claude-plugin/marketplace.json` with all 8 plugin entries.
9. Update `tests/lib.sh` (`ROOT`, `SKILL_PLUGINS`, `sk()` helper).
10. Run `bash tests/run.sh` — all green.
11. Commit and push.

**8 clusters total.** Under the 20 cap, biased towards minimum. Skill names are human-descriptive (tell a human what the skill does). **IMPLEMENTATION COMPLETE** — all 11 migration steps executed, all skill-related tests pass, committed.