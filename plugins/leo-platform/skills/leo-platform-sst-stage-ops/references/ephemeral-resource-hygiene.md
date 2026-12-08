# Ephemeral resources: owner, TTL, cleanup

Distilled from gstack (MIT) `ubicloud`; a rewrite, not a copy. Use for any short-lived cloud resource a session creates (a personal stage, a test VM, a preview environment).

- **Name it for its owner and its expiry** (`<kind>-<owner>-<purpose>-t<hours>`): a resource nobody can name is one nobody cleans up. Require the owner before creating.
- **Default small;** raise size only when a build or suite needs it, and set the TTL above the longest plausible run.
- **Clean up on every exit path,** and assume the cleaner can die (sleeping machine, dropped terminal, cancelled background job): run long jobs watched, never detached and forgotten, and let a reaper catch what the owner's process could not.
- **Reap only your own.** A reaper or sweeper destroys only resources it can match to the owner and an expired TTL; untagged resources and other owners' are never touched. A cross-owner sweep lists candidates first and destroys only with an explicit apply flag; a keep-list entry (`<name or prefix> until=<date> reason=<text>`) spares a resource until that date, and a malformed keep-list or a failed listing destroys nothing. Cap unkept TTLs (about 24 hours).
- **Check quota before creating** and refuse or wait rather than start a second lane; keep headroom free for merge and release checks.
- **Credentials:** a project-scoped token is read from the environment only; never echo it, write it to a file or commit it, and never run `env`, `printenv` or `set -x` while it is set.
