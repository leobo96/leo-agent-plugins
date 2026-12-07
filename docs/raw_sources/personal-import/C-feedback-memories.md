# C - Leo's feedback memories (files 87-171 of 171, orphan_diagnosis ... yagni_preference)

Source: `~/.claude/projects/-Users-leobo-Desktop-Repos-plannix/memory/feedback_*.md`, 85 files. Facts, ids, URLs and secrets deliberately not ported.
Duplicate check was done by grep against `skills/*/SKILL.md`, `skills/*/references/*.md`, `rules/core.md`, `docs/coverage/*.md`.

| file | preference | class | target | proposed rule text |
|---|---|---|---|---|
| orphan_diagnosis_needs_ownership_check | Diagnose unattributed CFN validation failure by listing what the stack still owns | GENERAL | aws-lambda-hono-sst | - **Unattributed CloudFormation "Validation failed":** ask which resources the stack still OWNS (`describe-stack-resources`), not whether the name exists. A physical name that exists but is untracked is the orphan blocking the create. |
| orphan_repo_wiring_check_writer | Before wiring an existing repo into a new read, grep for its writer | GENERAL | ddd-fcis | - **Before wiring an existing repo into a new read, grep its writers and other consumers.** Zero consumers means orphaned scaffolding, and a self-seeding default hides it by returning a zeroed row. |
| package_tsc_hides_sibling_errors | Per-package tsc reports 0 while sibling packages fail; only root check is truth | GENERAL | NEW:monorepo-tooling | - **Typecheck from the repo root.** A per-package `tsc` only sees its own `include`; sibling packages with their own tsconfig (e.g. the Lambda glue layer) can be red while it reads 0. |
| pagination_audit_per_read_not_per_repo | Audit DynamoDB pagination per read method, never per file | GENERAL | aws-lambda-hono-sst | - **Audit pagination per read method, never per file.** A repo can page its `Scan`s correctly while each `Query` issues one call and returns `Items` with no cursor loop. |
| peer_range_vs_resolved_version | Peer range is not the installed version; read the lockfile | GENERAL | NEW:monorepo-tooling | - **A peer range is not what got installed.** Read the lockfile resolution (a nested older copy is common) and verify with the real edit before concluding two packages share a major. |
| plan_links_spec_no_restate | Plan links the spec; does not restate goal/rationale | GENERAL | NEW:pr-and-plan-authoring | - **A plan links its spec in one line** and jumps to files plus exact code; it never re-summarizes the spec's goal, architecture or data audit. |
| plan_pr_authoring | Plan Summary in bullets, code previews, no gitignored-plan refs in PRs, refresh PR body per chunk | GENERAL | NEW:pr-and-plan-authoring | - **Plans open with a bullet `## Summary` (<=2 sentences) and a code preview per change.** Never cite local/gitignored plan files in PRs or commits; rewrite (not append to) the PR body after each chunk. |
| pr_body_parent_issue_cascade | Never write a parent tracker key in PR title/body/branch | GENERAL | NEW:pr-and-plan-authoring | - **Name only the issue a PR closes** in branch, title and body. Any tracker key is a link that triggers status automation; refer to a parent by words or URL in a code span. |
| pr_linear_rebase_no_debt_fcis | Rebase PR branches (no merge of base), do parked follow-ups now, new handlers FCIS | GENERAL | NEW:git-ci-mechanics | - **Rebase a PR branch onto its base, never merge the base in.** Verify with an empty diff against a backup tag. Parked small follow-ups are done in the same effort, not listed for later. |
| pr_screenshot_workflow | Host PR screenshots via secret gist or assets branch raw URL; never commit binaries | GENERAL | NEW:git-ci-mechanics | - **PR screenshots:** host via a secret gist or a review-assets branch and embed the raw URL; never commit binaries into the repo. Capture from the isolated story with a tight viewport, not full page. |
| preflight_report_only_checklist | Pre-ship preflight is report-only: status, branch vs origin, stale ports, base typecheck | GENERAL | NEW:git-ci-mechanics | - **Pre-flight before shipping is report-only:** git status, branch vs origin, stale dev/Storybook ports from old worktrees, base-branch typecheck. Fix nothing. |
| preset_consolidation_applies_new_look | Consolidating DS presets adopts the target look; no overrides to keep old pixels | GENERAL | react-components | - **Consolidating leo-design-system variants adopts the target variant's look.** Expect visual change and review it as before/after; add an override only where the result is rejected. |
| promotion_body_sync_auto | Auto-refresh the open promotion PR body after each staging merge | DUPLICATE | - | - (git-and-release-workflow, "Keep PR descriptions true without asking") |
| promotion_merge_is_leos | Open promotion PR as draft; never merge it | DUPLICATE | - | - (git-and-release-workflow, "Promotion PRs ... Merge into master only when explicitly told") |
| prune_prose_rule_when_lint_enforced | Delete a guideline's prose once a lint rule enforces it | GENERAL | NEW:docs-and-conventions-hygiene | - **When a convention becomes lint-enforced, delete its prose rule in the same PR.** The failing check is the teaching; the prose is only context cost. |
| push_no_consent_once_pr_open | Push freely once a PR is open; done means pushed | GENERAL | NEW:git-ci-mechanics | - **Once a PR exists for the branch, push follow-up commits without asking, and "done" means pushed**, not committed. A new branch or PR still asks first. |
| query_schemas_no_optional_coalesce_null | Read schemas have no optional fields; the handler coalesces absent to null | DUPLICATE | - | - (zod-schemas, "Optional vs nullable" bullet 1) |
| question_vs_artifact | Exploratory questions get a chat answer, not files or commits | GENERAL | CORE | - **"What would / how could / is it common" is discussion: answer in chat.** Create a file or commit only on an imperative request; if unsure, ask. |
| readmodel_consolidation_trace_data_provenance | Before reusing another module's read model, trace where the facts originate | GENERAL | ddd-fcis | - **Before consolidating one read model onto another, trace data provenance** (source, unit, conversion time, context available at call time), not just signatures; identical formulas can still be unreachable. |
| rebase_feature_branch_autonomously | Rebase a feature branch onto its base and force-with-lease without asking | GENERAL | NEW:git-ci-mechanics | - **Rebasing a feature branch onto its base and pushing `--force-with-lease` needs no confirmation.** Never on shared branches; re-run the checks first and stop on a real conflict. |
| refactor_plan_doc_then_step_execution | Refactor = numbered-step plan doc, review stop, one step per green-gate commit | GENERAL | NEW:refactoring-workflow | - **Refactors start as a plan of numbered steps** (files, public API change, wire impact, gate), reviewed before step 1. Then one step at a time, one commit per green gate. |
| refetch_before_force_push | --force-with-lease is only safe after a fresh fetch | GENERAL | NEW:git-ci-mechanics | - **`git fetch` immediately before any force-push.** The lease compares against your last fetch, so a stale one approves overwriting commits pushed since. |
| removing_product_keep_entitlements | Removing a product keeps its entitlement/role catalog | PLANNIX-SPECIFIC | - | - |
| render_all_in_temp_story_for_shots | Bulk screenshots: mount many components in one throwaway story | GENERAL | storybook-and-i18n | - **For bulk screenshot work, mount many components in one uncommitted throwaway story** instead of navigating story by story; check decorators and providers still apply. |
| repo_composes_db_not_inherits | Repos compose the DB client, never inherit persistence | DUPLICATE | - | - (aws-lambda-hono-sst/SKILL.md, "A repo composes the DB client") |
| repo_method_naming_and_no_write_reads | Match sibling repo-method naming (snake_case here); reads never write | GENERAL | ddd-fcis | - **Name a repo method like its siblings in the same interface**; never drift convention mid-interface. (No-write-reads half is already in ddd-fcis/references/repositories.md.) |
| required_field_on_add_command_breaks_deploy_order | New command field must be optional for one deploy | DUPLICATE | - | - (zod-schemas, "Deploy order" bullet) |
| required_form_field_breaks_existing_e2e | New required form field silently breaks every e2e spec that submits it | GENERAL | testing | - **Adding a required form field means updating every e2e spec that submits that form.** The symptom is a missing request or a later locator never appearing, never "forgot a field". |
| rerere_replays_bad_resolutions | git rerere replays recorded bad conflict resolutions | GENERAL | NEW:git-ci-mechanics | - **After a rerere-assisted rebase, diff the touched files** and grep for duplicated blocks; rerere records fingerprints, not correctness. |
| revert_after_rollback_is_noop | Reverting after CFN UPDATE_ROLLBACK_COMPLETE yields no delta | GENERAL | aws-lambda-hono-sst | - **Reverting code after a CloudFormation `UPDATE_ROLLBACK_COMPLETE` is a no-op** (same template, no `UpdateStack`). An empty revert diff is not proof the stack recovered; recover the stack itself. |
| run_conclusion_hides_job_results | gh run conclusion is a rollup; read job-level results | GENERAL | NEW:git-ci-mechanics | - **A workflow run's `conclusion` is a rollup.** Read job-level results (`gh run view --json jobs`) and the trigger event before saying a step did or did not run. |
| screenshot_relocates_ticket_target | Ticket screenshots override its prose file:line refs; open them first | GENERAL | NEW:verify-before-asserting | - **When a ticket has both file:line refs and screenshots, the screenshot adjudicates.** Open every one before scoping or declaring an item done. |
| sdd_task_brief_worktree_scratch_collision | Subagent-driven-dev scratch files collide across worktrees | STALE-OR-NOT-A-RULE | - | - (single-tool incident; one-line cwd advice) |
| sentry_fix_workflow_standing_rule | Fix-issue flow: root cause with evidence, failing test, fix, passing test, PR | DUPLICATE | - | - (debugging-and-verification, "Hypotheses before edits", "Red before green") |
| sentry_triage_intent | Prefer resolved/next-release over ignore-forever; "downgrade" means snooze | GENERAL | NEW:sentry-triage | - **Close fixed Sentry issues as resolved / resolved-in-next-release, never ignore-forever** (it kills regression detection). "Downgrade/lower priority" means snooze, not a level change. |
| settle_ia_before_mass_generating_docs | Lock audience, reader job and page model on one exemplar before fan-out | GENERAL | NEW:docs-and-conventions-hygiene | - **Before generating a multi-page doc set, settle audience, reader job and page model on one signed-off exemplar.** Mass-generating first forces repeated full regenerations. |
| sheet_footer_buttons_fullwidth | Footer CTAs fullWidth, stacked, primary last | DUPLICATE | - | - (ux-principles, "Stacked footer buttons go by emphasis") |
| show_me_means_open_not_screenshot | "Show me" = start Storybook and hand over the story URL | GENERAL | storybook-and-i18n | - **"Show me in Storybook" means start the server and give the story URL**, not a Playwright screenshot. He eye-checks hover, focus, viewport and siblings himself. |
| small_cleanups_in_the_pr | Fix small in-area leftovers in the same PR | GENERAL | NEW:refactoring-workflow | - **Small, mechanical, in-area cleanups (stray export, cast fake, stale comment, rename) go in the same PR**, not a "follow-up tidy". Stop and ask only if it widens scope. |
| sst_deploy_consent | Which SST stages may be deployed without asking | PLANNIX-SPECIFIC | - | - |
| sst_dev_bridge_flake | Intermittent 400/500 under sst dev are bridge lossiness | STALE-OR-NOT-A-RULE | - | - (incident log) |
| sst_dev_deploys_stacks | sst dev deploys every stack to the stage; not zero-risk | GENERAL | aws-lambda-hono-sst | - **`sst dev` is not local-only: it deploys every declared stack to the stage first**, and the stage keeps that branch's code afterward. Gate it like a deploy; never pitch it as zero-risk. |
| sst_dev_does_not_reap_removed_stacks | sst dev never deletes stacks removed from config | GENERAL | aws-lambda-hono-sst | - **`sst dev` cannot verify stack deletion or export changes**: it deploys what the config declares and never reaps removed stacks. Verify those with a real deploy/remove. |
| sst_remove_before_deploy_retry | Run sst remove before retrying a failed deploy | GENERAL | aws-lambda-hono-sst | - **After a failed deploy leaving rollback/dependency-failed stacks, `sst remove` the stage before retrying**; don't hand-delete only the orphan the last error named. |
| stack_consolidation_find_lambdalith_precedent | Merging Lambdas: copy the existing union stack pattern | PLANNIX-SPECIFIC | - | - |
| stack_filename_is_not_function_name | Stack filename differs from exported function; grep the export | PLANNIX-SPECIFIC | - | - |
| stack_handler_path_tsc_invisible | Handler paths are strings; tsc stays green on moved/deleted entries | GENERAL | aws-lambda-hono-sst | - **After moving/renaming/deleting a Lambda entry file, grep every stack for the old handler path string.** `tsc` never resolves them; only bundling or invoke fails. |
| staging_is_dev_branch | Staging is the dev branch since a date | STALE-OR-NOT-A-RULE | - | - (time-bound branch fact; repo CLAUDE.md owns it) |
| standing_consent_plan_after_spec_approval | Approved spec is standing consent to write the plan | GENERAL | NEW:pr-and-plan-authoring | - **Once a spec is explicitly approved, go straight to writing the plan** in the same turn; still ask before starting implementation. |
| start_dev_servers_means_web_and_sst | "Start dev servers" = web + backend dev, via the command | PLANNIX-SPECIFIC | - | - |
| start_next_chunk_while_ci_runs | While CI runs, start the next ready chunk | GENERAL | NEW:git-ci-mechanics | - **While CI runs on one chunk, start implementing the next already-specified chunk** (not on the branch under CI) instead of idling on a watch. CONFLICTS with git-and-release-workflow "Use the CI wait". |
| static_classes_organize_modules | Prefer static classes over loose functions; inline single-use wrappers | DUPLICATE | - | - (ddd-fcis/references/cqrs-and-fcis.md "Static classes organise modules"; rules/core.md "Abstract only with 3+") |
| story_play_fn_for_ui_state | play fns may drive UI state, never assert | DUPLICATE | - | - (storybook-and-i18n, Storybook bullet on `play`) |
| storybook_links_end_of_message | Any turn touching Storybook ends with story links | GENERAL | storybook-and-i18n | - **A turn that touches Storybook ends with links to the relevant stories, as the last section**, unprompted; take ids from the live `index.json`. |
| subagent_background_bash_stuck | Tell implementer subagents to run verification in foreground; take over on malformed return | GENERAL | NEW:subagent-orchestration | - **Brief implementer subagents to run tests/typechecks in the foreground** and never background-and-poll. On a malformed return, inspect the worktree and take over rather than re-prompting. |
| surface_coverage_audit_scope | What counts as a missing story; exclusions | PLANNIX-SPECIFIC | - | - |
| surface_wip_bugs_not_bury | Name a bug in the user's WIP edit and offer a fix | GENERAL | NEW:collaboration-conduct | - **A real defect in the user's WIP that green `tsc`/lint won't catch gets named plainly with an offered fix**; never silently fixed and never rationalized away as "not mine". |
| surgical_json_edits | Never rewrite a whole JSON file to change a key | DUPLICATE | - | - (engineering-principles, "Don't reformat, rename, refactor or improve unrelated code") |
| test_fix_direct_push_staging | CI/test fixes ff-push straight to the red branch, no PR | GENERAL | NEW:git-ci-mechanics | - **A verified fix to a red CI run, flaky test or test-runner config on an integration branch is fast-forward pushed to that branch**, no PR; close any open PR for it and back-port. |
| ts_distributive_extract_intersection | Generic `Extract<U,{k:F}>["v"]` collapses to an intersection | GENERAL | typescript-core | - **Generic `Extract<U, { k: F }>["value"]` indexes into an intersection.** Wrap it: `F extends F ? Extract<U, { k: F }>["value"] : never`. |
| tsc_build_perf | Per-symbol package exports and flattened sub-barrels speed tsc; project references and z.infer detachment do not | GENERAL | NEW:monorepo-tooling | - **To speed up monorepo tsc, first find which command is slow** (`--listFiles` by dep). What works: per-symbol `exports` when a barrel mixes FE-safe and BE-only code; flatten sub-barrels. |
| ui_only_action_elements | A screen holds only elements needed to take the action | GENERAL | ux-principles | - **A screen carries only what enables or confirms the action** (inputs, decision data, primary CTA). Every extra element needs a stated exception reason; irreversible actions always get a confirmation naming what changes. |
| ui_tests_after_push_feature_branch_only | Post-push UI testing is for feature branches; direct pushes to shared branches need green first | GENERAL | NEW:git-ci-mechanics | - **Deferring UI tests until after push is feature-branch-only.** A direct push to a shared integration branch must be green locally first; there is no gate after it. |
| umbrella_pr_for_multi_pr_work | Several deployable PRs get one umbrella PR plus sub-PRs; group by deploy | GENERAL | NEW:git-ci-mechanics | - **Independently deployable PRs get an umbrella PR with a draft sub-PR per change**; "ship" a sub-PR squashes into the umbrella. Group by deploy, not topic; deploy-ordered PRs go separately with a HOLD marker. |
| umbrella_roles_only_abstractions | Umbrella PR carries only its stated theme | PLANNIX-SPECIFIC | - | - |
| uncertain_role_apply_design_md | Uncertain role/tone: decide from the leo-design-doc role table | PLANNIX-SPECIFIC | - | - |
| unwrapnullable_outer_only | unwrapNullable peels only the outer wrapper | GENERAL | zod-schemas | - **`unwrapNullable` maps top-level fields only.** A nested object/union keeps inner `.nullable()` fields, so composing a command from it changes accepted input; check nested halves. |
| use_bruno_env_creds_for_prod_signin | Use the env-file creds for prod sign-in | PLANNIX-SPECIFIC | - | - (credential location; do not port) |
| verify_before_asserting | Verify the one load-bearing fact before claiming blocker/dead/missing | GENERAL | NEW:verify-before-asserting | - **Before asserting a blocker, root cause, "dead" or "missing", run one cheap command at the authoritative source.** Memory, old plans, explorer reports and lagging branches go stale; "zero consumers" is checked repo-wide. |
| verify_layout_in_real_ancestor_chain | CSS overflow/max-height bugs: reproduce in the real ancestor chain | GENERAL | react-components | - **Reproduce overflow/max-height bugs in the real page, not an isolated story.** Confirm the scroll axis, then walk ancestors to find which supplies the definite height. |
| verify_pipeline_behavior_preservation | "Output unchanged" refactors need the downstream golden/integration suite | GENERAL | testing | - **A behavior-preserving refactor is verified through the downstream/golden suite**, not only unit tests and typecheck; a dropped field or wrong default is shape-compatible. |
| verify_scoring_math_via_pure_functions | Drive the real pure functions with real inputs before choosing a fix | GENERAL | NEW:verify-before-asserting | - **For a scoring/aggregation bug, run the actual pure functions on the case's real inputs** before naming a root cause; hand-math mislabels scenarios and picks the wrong lever. |
| verify_stacks_via_backend_leo_deploy | Stack-wiring PRs verify via a real personal-stage deploy, not synth | GENERAL | aws-lambda-hono-sst | - **Verify pure stack-wiring changes with a real deploy to a personal stage, not `synth`.** A dangling handler ref bundles fine and only fails at invoke. |
| verify_ui_flow_exists_before_designing | Design BE flows from what the UI actually sends | GENERAL | ddd-fcis | - **Before designing a backend flow, grep the frontend caller for what it actually populates.** A permissive schema field is not a feature; a hardcoded `null` means no real flow. |
| visual_review_means_image_pairs | Screenshot-based review = before/after image pairs, even at zero diff | GENERAL | storybook-and-i18n | - **A screenshot-based visual review shows before/after image pairs, grouped 4-5 at a time**, even when the pixel diff is zero; the gate number is a badge beside them. |
| vitest_run_from_package_root | Run vitest from the package root or aliases fail | GENERAL | testing | - **Run vitest from the package root by absolute path.** After cwd drift, every file failing with "cannot find package <self-alias>" is a resolution artifact, not a real failure. |
| wealth_es_uniform_module_deps_kept | Keep uniform module-deps type | PLANNIX-SPECIFIC | - | - |
| web_component_test_invocation | Run component tests in run mode, never watch | GENERAL | testing | - **Non-interactive/background test runs use `vitest run`, never a watch script**; watch never exits and yields no summary. |
| whole_branch_review_catches_seam_regressions | Per-task reviews miss cross-task seams; final whole-branch review is the gate | GENERAL | NEW:subagent-orchestration | - **Never skip the whole-branch final review in task-by-task execution.** Consolidating calls silently widens which failures propagate vs get swallowed; name that seam in the reviewer brief. |
| wide_refactor_use_ast_codemod | Mass mechanical refactor: AST codemod driven by tsc diagnostics, skip-and-log | GENERAL | NEW:refactoring-workflow | - **For hundreds of call sites, drive an AST codemod from `tsc`'s own diagnostics** and make it skip-and-log unresolved sites rather than guess; hand edits plus regex stop converging. |
| workflow_dispatch_bypasses_pr_gates | "Does not run on PRs" is not unreachable; check workflow_dispatch | GENERAL | NEW:git-ci-mechanics | - **Before saying a CI signal is only available after merge, check the workflow for `workflow_dispatch`**; it runs the real build against any branch and bypasses draft/path gates. |
| worktree_env_local | Fresh worktree lacks gitignored env files and node_modules | GENERAL | NEW:git-ci-mechanics | - **At worktree creation, copy every gitignored env file from the primary checkout and run install** (`git status --ignored`); an empty-host / invalid-URL error means a missing one. |
| worktree_playwright_port_reuse | reuseExistingServer silently tests the primary tree's stale server | GENERAL | testing | - **Before e2e from a worktree, confirm nothing else listens on the dev port.** `reuseExistingServer` silently tests another tree's old code and false-passes or false-fails. |
| worktree_rules | Primary checkout is shared; work in worktrees; read/test at the worktree path | GENERAL | NEW:git-ci-mechanics | - **Never edit in the shared primary checkout; create the destination worktree first**, and read/test at its absolute path. When a task names a PR, confirm its branch before acting. |
| yagni_preference | YAGNI on type abstraction, factories, future-proofing | GENERAL | typescript-core | - **With one provider, re-expose its types directly**; no type-level tests for properties no consumer uses, no provider-neutral layer until a second provider exists. |

## (1) Counts per class

- GENERAL: 62
- DUPLICATE: 10 (promotion_body_sync, promotion_merge, query_schemas, repo_composes, required_field_on_add_command, sentry_fix_workflow, sheet_footer, static_classes, story_play_fn, surgical_json_edits)
- PLANNIX-SPECIFIC: 10
- STALE-OR-NOT-A-RULE: 3
- Total 85

Targets among GENERAL: NEW themes 34, aws-lambda-hono-sst 8, testing 5, ddd-fcis 4, storybook-and-i18n 4, typescript-core 2, react-components 2, zod-schemas 1, ux-principles 1, CORE 1.

## (2) Proposed NEW themes (rule count)

- git-ci-mechanics: 15 (rebase/force-push/rerere, CI run reading, workflow_dispatch, umbrella PRs, worktrees, direct CI-fix pushes, PR screenshots, preflight)
- pr-and-plan-authoring: 4
- monorepo-tooling: 3
- verify-before-asserting: 3
- refactoring-workflow: 3
- subagent-orchestration: 2
- docs-and-conventions-hygiene: 2
- collaboration-conduct: 1
- sentry-triage: 1

Note: the git-ci-mechanics rules extend the new git-and-release-workflow skill and verify-before-asserting extends debugging-and-verification; they could be merged there instead of new skills. Only 1-rule themes (collaboration-conduct, sentry-triage) should fold into agent-working-style / aws-lambda-hono-sst instead of a skill of their own.

## (3) Contradictions with plugin rules

1. start_next_chunk_while_ci_runs: "START IMPLEMENTING IT while CI runs on the current one" (starts without asking) vs git-and-release-workflow: "Use the CI wait ... propose ONE concrete task meanwhile ... Start it only on a yes, never on the branch under CI". Decide which wins (MEMORY.md "Don't idle on CI" sides with the memory).
2. repo_method_naming_and_no_write_reads: "Backend repo methods stay snake_case ... match sibling methods" vs aws-lambda-hono-sst/SKILL.md: "Repo standard surface: `find` / `list` / `save` (`getById`/`safeGetById`/`safe_get` are legacy)". The memory says match siblings; the plugin prescribes one surface. Reconcile as "new repos use find/list/save; existing interfaces keep their sibling convention".
3. small_cleanups_in_the_pr: "fix in-area leftovers in the same PR; never defer as follow-up tidy" vs engineering-principles: "Mention unrelated issues instead of fixing them" / "Change only what the request requires". Compatible only if scoped to leftovers in code the PR already touches; the rule text must say so.
4. test_fix_direct_push_staging: direct fast-forward push, no PR, no ask, vs git-and-release-workflow "Check the PR base before opening it ... Wait for CI to finish before merging". Not a literal clash but it bypasses the PR flow; keep it opt-in, scoped to red CI on integration branches.

## (4) Top 15 GENERAL rules not yet in the plugin

1. question_vs_artifact (CORE): exploratory questions get a chat answer; no files or commits unless imperative.
2. verify_before_asserting: one cheap command at the authoritative source before claiming blocker/dead/missing; memory and old plans go stale.
3. verify_pipeline_behavior_preservation: "output unchanged" refactors must pass the downstream golden/integration suite.
4. refetch_before_force_push: fetch immediately before any force-push; the lease trusts your last fetch.
5. wide_refactor_use_ast_codemod: tsc-diagnostic-driven AST codemod, skip-and-log, for hundreds of call sites.
6. whole_branch_review_catches_seam_regressions: final whole-branch review is the gate; consolidations widen swallow/propagate scope.
7. run_conclusion_hides_job_results + workflow_dispatch_bypasses_pr_gates: read job-level CI results; check workflow_dispatch before saying a signal is post-merge only.
8. stack_handler_path_tsc_invisible: grep stacks for handler path strings after moving Lambda entries; tsc cannot see them.
9. sst_dev_deploys_stacks / does_not_reap_removed_stacks: sst dev deploys real stacks and cannot verify stack removal.
10. pr_linear_rebase_no_debt_fcis: rebase, never merge base into a PR branch; do parked follow-ups now.
11. rebase_feature_branch_autonomously: rebase + force-with-lease on feature branches without asking, after a fresh fetch.
12. verify_ui_flow_exists_before_designing: leo-design backend flows from what the frontend caller really sends.
13. ui_only_action_elements: only elements needed to take the action; extras need a stated reason.
14. verify_layout_in_real_ancestor_chain: reproduce CSS overflow bugs in the real page, confirm scroll axis first.
15. orphan_repo_wiring_check_writer + pagination_audit_per_read: grep writers before wiring a repo; audit pagination per read method.

Runners-up: pr_body_parent_issue_cascade, worktree_env_local, unwrapnullable_outer_only, ts_distributive_extract_intersection, web_component_test_invocation, worktree_playwright_port_reuse, show_me_means_open.

## OPEN_QUESTIONS

- Memory bodies were read as description plus the first ~7 lines (not every line) of each file to fit context; classification relied on that and the descriptions. Long files (tsc_build_perf, verify_before_asserting, worktree_rules, umbrella_pr) have more detail than captured in the proposed text.
- Should the new themes become separate skills or fold into git-and-release-workflow / debugging-and-verification / agent-working-style? Suggested folding noted under (2).
- preflight_report_only and pr_screenshot_workflow are borderline GENERAL (tooling-tied); drop if the plugin should stay lean.
