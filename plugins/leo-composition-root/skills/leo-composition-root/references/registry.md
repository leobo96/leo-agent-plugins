# Registry

The only place an alias is bound to a plugin and a skill or agent. A plugin's text says "the `<alias>` dependency"; this table says what that is and whether it is required.

| Alias | Kind | Plugin | Name | Need |
|---|---|---|---|---|
| `agent-conduct` | skill | `leo-constitution` | `leo-constitution-agent-behavior-rules` | optional |
| `authentication` | skill | `leo-product` | `leo-product-eng-better-auth` | optional |
| `backend-scaffolding` | skill | `leo-product` | `leo-product-eng-scaffold-backend-module` | optional |
| `branch-retargeting` | skill | `leo-platform` | `leo-platform-retarget-branch` | optional |
| `branch-workflow` | skill | `leo-platform` | `leo-platform-git-flow-release` | optional |
| `bug-diagnosis` | skill | `leo-qa` | `leo-qa-debug-bug-fix-verification` | optional |
| `change-propagation` | skill | `leo-platform` | `leo-platform-backport` | optional |
| `code-reviewer` | agent | `leo-product` | `leo-eng-reviewer` | optional |
| `coder` | agent | `leo-product` | `leo-eng` | optional |
| `component-extraction` | skill | `leo-product` | `leo-product-eng-extract-components` | optional |
| `convention-audit` | skill | `leo-product` | `leo-product-eng-reviewer-convention-audit` | optional |
| `data-migration` | skill | `leo-platform` | `leo-platform-persisted-schema-migration` | optional |
| `dependency-update-review` | skill | `leo-prod-ops` | `leo-prod-ops-triage-dependabot` | optional |
| `design-critique` | skill | `leo-product` | `leo-product-design-reviewer-critique-review` | optional |
| `developer-experience` | agent | `leo-dev-ex` | `leo-dev-ex` | optional |
| `docs-policy` | skill | `leo-librarian` | `leo-librarian-docs-governance` | optional |
| `engineer-roles` | skill | `leo-constitution` | `leo-constitution-engineer-roles` | optional |
| `handoff` | skill | `leo-soft-skills` | `leo-soft-skills-handoff` | optional |
| `interface-copy` | skill | `leo-product` | `leo-product-design-ui-copy-rules` | optional |
| `issue-creation` | skill | `leo-product` | `leo-product-pm-create-tracker-issue` | optional |
| `launch-readiness` | skill | `leo-product` | `leo-product-eng-pre-launch-sweep` | optional |
| `local-servers` | skill | `leo-soft-skills` | `leo-soft-skills-dev-servers` | optional |
| `maintainer` | agent | `leo-prod-ops` | `leo-product-maintain` | optional |
| `owner-preferences` | skill | `leo-admin` | `leo-admin-preferences` | optional |
| `pipeline-repair` | skill | `leo-qa` | `leo-qa-ci-failure-fixer` | optional |
| `platform-operator` | agent | `leo-platform` | `leo-platform` | optional |
| `pr-readiness` | skill | `leo-platform` | `leo-platform-pr-hygiene-gate` | optional |
| `pre-work-checks` | skill | `leo-platform` | `leo-platform-preflight-checks` | optional |
| `product-hub` | agent | `leo-product` | `leo-head-of-product` | optional |
| `product-manager` | agent | `leo-product` | `leo-pm` | optional |
| `production-error-handling` | skill | `leo-prod-ops` | `leo-prod-ops-prod-error-triage` | optional |
| `promotion` | skill | `leo-platform` | `leo-platform-promote` | optional |
| `quality-assurance` | agent | `leo-qa` | `leo-qa` | optional |
| `quality-gate` | skill | `leo-qa` | `leo-qa-sign-off` | optional |
| `registry` | skill | `leo-composition-root` | `leo-composition-root` | required |
| `repo-vocabulary` | skill | `leo-composition-root` | `leo-composition-root-repo-concepts` | required |
| `role-playing` | skill | `leo-soft-skills` | `leo-soft-skills-impersonate-role` | optional |
| `satellite-app-handoff` | skill | `leo-platform` | `leo-platform-satellite-app-handoff` | optional |
| `secure-coding` | skill | `leo-product` | `leo-product-eng-security-rules` | optional |
| `security-assurance` | agent | `leo-security` | `leo-security` | optional |
| `security-gate` | skill | `leo-security` | `leo-security-sign-off` | optional |
| `serverless-hosting` | skill | `leo-product` | `leo-product-eng-serverless-backend` | optional |
| `shipping` | skill | `leo-platform` | `leo-platform-ship` | optional |
| `spec-driven-coding` | skill | `leo-product` | `leo-product-eng-coder-spec-driven` | optional |
| `team-messaging` | skill | `leo-soft-skills` | `leo-soft-skills-write-team-messages` | optional |
| `tech-lead` | agent | `leo-ctpo` | `leo-ctpo` | optional |
| `test-strategy` | skill | `leo-qa` | `leo-qa-test-architecture-rules` | optional |
| `typed-language-rules` | skill | `leo-product` | `leo-product-eng-typescript-rules` | optional |
| `urgent-fix` | skill | `leo-prod-ops` | `leo-prod-ops-hotfix` | optional |
| `user-journey-check` | skill | `leo-qa` | `leo-qa-journey-walk` | optional |
| `wiki-curation` | skill | `leo-librarian` | `leo-librarian-curate-wiki` | optional |
| `workflow-fallbacks` | skill | `leo-constitution` | `leo-constitution-superpowers-stand-ins` | optional |

## Exact-name exceptions

Names that stay literal because the harness needs them: an agent's `skills:` preload, hook scripts, templates and config values, and the `leo-admin` commands. A slash command needs a fixed target, so each command names the skill it aliases.

`leo-admin` commands: `leo-add-skill-to-organization`, `leo-backport`, `leo-create-tracker-issue`, `leo-curate-wiki`, `leo-extract-components`, `leo-find-enforcement-opportunities`, `leo-fold-corpus-rules`, `leo-hotfix`, `leo-promote`, `leo-retarget-branch`, `leo-scaffold-backend-module`, `leo-session-prompt-audit`, `leo-ship`, `leo-triage-dependabot`, `leo-triage-sentry-nonprod`, `leo-triage-sentry-prod`.
