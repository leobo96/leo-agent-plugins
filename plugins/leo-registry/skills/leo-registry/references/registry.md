# Registry

The only place an alias is bound to a plugin. A plugin's text says "the `<alias>` dependency"; this table says which plugin and whether it is required.

- **capability**: another plugin does the work (an agent, a gate, a workflow). The row names the plugin only; that plugin's dependencies skill has a `## Provides` table mapping the capability to its own skill or agent.
- **knowledge**: rules the caller loads into its own context. The row names the plugin and the exact skill. Most knowledge aliases resolve into `leo-shared` (conduct, handoff, routing, role-playing and more) and ten of eleven plugins use some of them. That is expected and is not a declared dependency: a plugin declares only its `registry` row, uses an alias by name, and the registry can rebind it.

| Alias | Type | Plugin | Name | Need |
|---|---|---|---|---|
| `agent-conduct` | knowledge | `leo-shared` | `leo-shared-agent-behavior-rules` | optional |
| `authentication` | knowledge | `leo-product` | `leo-product-eng-better-auth` | optional |
| `backend-scaffolding` | capability | `leo-product` | - | optional |
| `branch-retargeting` | capability | `leo-platform` | - | optional |
| `branch-workflow` | capability | `leo-platform` | - | optional |
| `bug-diagnosis` | knowledge | `leo-qa` | `leo-qa-debug-bug-fix-verification` | optional |
| `change-propagation` | capability | `leo-platform` | - | optional |
| `code-reviewer` | capability | `leo-product` | - | optional |
| `coder` | capability | `leo-product` | - | optional |
| `component-extraction` | capability | `leo-product` | - | optional |
| `convention-audit` | capability | `leo-product` | - | optional |
| `data-migration` | capability | `leo-platform` | - | optional |
| `dependency-update-review` | capability | `leo-prod-ops` | - | optional |
| `design-critique` | capability | `leo-product` | - | optional |
| `developer-experience` | capability | `leo-dev-ex` | - | optional |
| `docs-policy` | capability | `leo-librarian` | - | optional |
| `engineer-roles` | knowledge | `leo-shared` | `leo-shared-engineer-roles` | optional |
| `error-monitor` | capability | `leo-adapters` | - | optional |
| `handoff` | knowledge | `leo-shared` | `leo-shared-handoff` | optional |
| `interface-copy` | knowledge | `leo-product` | `leo-product-design-ui-copy-rules` | optional |
| `issue-creation` | capability | `leo-product` | - | optional |
| `launch-readiness` | capability | `leo-product` | - | optional |
| `local-servers` | knowledge | `leo-shared` | `leo-shared-dev-servers` | optional |
| `maintainer` | capability | `leo-prod-ops` | - | optional |
| `owner-preferences` | knowledge | `leo-admin` | `leo-admin-preferences` | optional |
| `pipeline-repair` | capability | `leo-qa` | - | optional |
| `platform-operator` | capability | `leo-platform` | - | optional |
| `pr-readiness` | capability | `leo-platform` | - | optional |
| `pre-work-checks` | capability | `leo-platform` | - | optional |
| `product-hub` | capability | `leo-product` | - | optional |
| `product-manager` | capability | `leo-product` | - | optional |
| `production-error-handling` | capability | `leo-prod-ops` | - | optional |
| `promotion` | capability | `leo-platform` | - | optional |
| `quality-assurance` | capability | `leo-qa` | - | optional |
| `quality-gate` | capability | `leo-qa` | - | optional |
| `registry` | knowledge | `leo-registry` | `leo-registry` | required |
| `repo-vocabulary` | knowledge | `leo-registry` | `leo-registry-repo-concepts` | required |
| `role-playing` | knowledge | `leo-shared` | `leo-shared-impersonate-role` | optional |
| `router` | capability | `leo-router` | - | optional |
| `routing` | knowledge | `leo-shared` | `leo-shared-routing` | optional |
| `satellite-app-handoff` | capability | `leo-platform` | - | optional |
| `secure-coding` | knowledge | `leo-product` | `leo-product-eng-security-rules` | optional |
| `security-assurance` | capability | `leo-security` | - | optional |
| `security-gate` | capability | `leo-security` | - | optional |
| `serverless-hosting` | knowledge | `leo-product` | `leo-product-eng-serverless-backend` | optional |
| `shipping` | capability | `leo-platform` | - | optional |
| `spec-driven-coding` | knowledge | `leo-product` | `leo-product-eng-coder-spec-driven` | optional |
| `support-inbox` | capability | `leo-adapters` | - | optional |
| `team-messaging` | knowledge | `leo-shared` | `leo-shared-write-team-messages` | optional |
| `test-strategy` | knowledge | `leo-qa` | `leo-qa-test-architecture-rules` | optional |
| `tracker` | capability | `leo-adapters` | - | optional |
| `typed-language-rules` | knowledge | `leo-product` | `leo-product-eng-typescript-rules` | optional |
| `urgent-fix` | capability | `leo-prod-ops` | - | optional |
| `user-journey-check` | capability | `leo-qa` | - | optional |
| `wiki-curation` | capability | `leo-librarian` | - | optional |
| `workflow-fallbacks` | knowledge | `leo-shared` | `leo-shared-superpowers-stand-ins` | optional |

## Exact-name exceptions

Names that stay literal because the harness needs them: an agent's `skills:` preload, hook scripts, templates and config values, and the `leo-admin` commands. A slash command needs a fixed target, so each command names the skill it aliases.

`leo-admin` commands: `leo-add-skill-to-organization`, `leo-backport`, `leo-create-tracker-issue`, `leo-curate-wiki`, `leo-extract-components`, `leo-find-enforcement-opportunities`, `leo-fold-corpus-rules`, `leo-hotfix`, `leo-promote`, `leo-retarget-branch`, `leo-scaffold-backend-module`, `leo-session-prompt-audit`, `leo-ship`, `leo-triage-dependabot`, `leo-triage-sentry-nonprod`, `leo-triage-sentry-prod`.
