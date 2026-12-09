# Organization map

Build the map from the repo, never from memory: plugins and agents change.

1. Plugins: `ls plugins`; for each, read `plugins/<plugin>/.claude-plugin/plugin.json` (`description`) and list `plugins/<plugin>/skills`.
2. Agents: `plugins/<plugin>/agents/*.md`; read the frontmatter `description` and `skills:` list.
3. Roles: read the `engineer-roles` dependency (product vs platform lanes) and the routing table of the `tech-lead` dependency.
4. Naming: a skill's folder name is `<plugin-suffix>-<role>-<topic>` (for example `leo-product-eng-...`, `leo-qa-...`); the prefix is the strongest placement signal.
5. Commands: user-invoked skills live in their plugin with an alias under `plugins/leo-admin/commands/`.

Output a compact table: plugin, lane, agents, skill count.
