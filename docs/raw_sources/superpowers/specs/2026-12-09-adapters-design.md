> **Superseded (historical):** written before the 13-plugin layout (`leo-registry`, `leo-shared`, `leo-ctpo` and others). Plugin names below may be old; see ARCHITECTURE.md and `plugins/leo-registry/skills/leo-registry/references/modules.md` for the current state.

# Ports and adapters: `leo-adapters`

## Intent
The router listed 22 MCP tools (Linear, Sentry, ActiveCampaign, Chrome) in its `tools:` line, and three role skills hardcode MCP tool names in `allowed-tools` (Linear in `create-tracker-issue` and `prd-to-tracker-work`, Intercom in `write-support-articles`). The user wants the router free of MCP and the vendor knowledge in one new plugin, `leo-adapters`.

## Goals
- The router names no MCP tool (done in the working tree: 22 tools removed, router 0.6.1).
- A **port** is a vendor-neutral operation set, a capability alias in the registry; an **adapter** binds one port to one product's MCP tools.
- Role skills ask the port ("the `tracker` dependency") and name no vendor tool.
- Swapping a vendor changes only an adapter and the repo's vocabulary value.

## Non-goals
- No change to control (who directs whom) or to the single `registry` dependency row.
- No new ports beyond those a skill uses today; ActiveCampaign has no consumer and is dropped, not ported.

## Anti-goals
- Adapter text leaking vendor names into role plugins; MCP tool names left in any non-adapter plugin.
- A port so generic it hides what a role needs (keep operations to what current skills call).

## Constraints
- A skill's `allowed-tools` frontmatter applies while that skill is active, so MCP tool names live in the adapter skills only.
- Skill text uses alias words; the name scanner exempts only the router's registry and vocabulary skills and the new adapter skills' own tool names (MCP names are not plugin names).
- Case 29 (capability wording) forbids `mcp__` outside the allowlist; adapters are added to it.

## Approaches
1. **New `leo-adapters` plugin (chosen by the user).** Vendor-only knowledge in one place; costs a twelfth plugin and one more registry hop.
2. Adapters inside `leo-prod-ops` and `leo-product`: no new plugin, but adapters spread over two role plugins. Rejected.
3. Per-repo adapter in the vocabulary: no shared tests, drift per repo. Rejected.
4. Remove MCP only, no port: leaves the router without tracker or monitor access. Rejected.

## Design
- Plugin `leo-adapters`, 12 plugins in all, one `registry` row, own `Provides` table.
- **Port skills** (capability aliases `tracker`, `support-inbox`, `error-monitor`): `leo-adapters-tracker`, `leo-adapters-support-inbox`, `leo-adapters-error-monitor`. Each defines the port's operations and result shapes and a table "vocabulary value to adapter skill".
  - `tracker`: get-issue, list-issues, list-comments, save-issue, save-comment, list-statuses, list-labels (what the Linear-using skills call today).
  - `support-inbox`: search-conversations, get-conversation (what `write-support-articles` calls).
  - `error-monitor`: search-issues, get-issue-or-event, update-issue.
- **Adapter skills**: `leo-adapters-linear`, `leo-adapters-intercom`, `leo-adapters-sentry`. Frontmatter `allowed-tools` lists the MCP tools; the body maps each port operation to a tool and its arguments. Selected by the repo's `Tracker`, `Support inbox`, `Error monitoring` values (already in the vocabulary).
- Registry: three new capability rows (`tracker`, `support-inbox`, `error-monitor`, optional), owner `leo-adapters`, with Provides rows to the port skills.
- Role skills: `create-tracker-issue`, `prd-to-tracker-work`, `write-support-articles` lose their `mcp__` `allowed-tools` and say "the `tracker` dependency" (resp. `support-inbox`); not installed means the optional rule (say so, skip).
- Router: already free of MCP; its triage text asks the `error-monitor` and `tracker` dependencies where it reads them.
- Tests: case 34 sees the new capability rows and Provides; a new check "no `mcp__` outside `leo-adapters`" (replaces the case 29 allowlist entries); each adapter's tools cover every operation its port lists.
- Docs: README (twelve plugins), FEATURE_MAP, ARCHITECTURE, CHANGELOG, chart.

## Left to the builder
Exact MCP tool-to-operation mapping (taken from the current `allowed-tools` lists), operation argument names, wording of port skills.
