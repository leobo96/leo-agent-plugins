# Updating an existing Linear issue

- **Use the `linear` CLI** (through the `tracker` dependency), never Linear's MCP tools or the claude.ai connector. If the CLI is not installed or not logged in, say so instead of falling back to the MCP.
- **Re-fetch before you state or write.** A status claim needs a fresh `linear issue view <ID>` plus `linear issue comment list <ID>` in the same step; the view alone omits the comments where test results live. When summarizing a `linear issue query` result, check every row against the claim.
- **Every change gets a comment** in the same step: status move, reparent, retitle or description rewrite, saying what changed and why. Never change an issue silently, and never claim "unchanged" without re-reading its status after the change.
- **Closing a parent can complete its sub-issues.** List the children before closing and again after; reopen and comment on any child whose work is not done.
- **A sub-issue joins a cycle only if its parent is in that cycle too.** Creating a sub-issue under an uncycled parent leaves `cycle` unset; flag an existing mismatch instead of silently fixing it.
- **Human-only statuses are the ones the repo's vocabulary lists** (`Human-only statuses`). Never move an issue to one and never suggest it, including in a closing `Next:` line. Any other status (for example `Done`) is allowed when it fits.
