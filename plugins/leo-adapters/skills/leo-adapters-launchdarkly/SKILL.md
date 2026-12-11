---
name: leo-adapters-launchdarkly
description: Use when the repo uses LaunchDarkly feature flags and a flag must be read or changed: the `ldcli` commands, the helper scripts, the permissions, and why a progressive rollout does not fit a flag that carries a number.
allowed-tools: 'Bash(*/leo-adapters-launchdarkly/scripts/ld-flag-get.sh:*), Bash(ldcli flags get:*), Bash(ldcli flags list:*), Bash(ldcli projects list:*), Bash(ldcli environments list:*), Bash(ldcli config --list:*)'
---

# LaunchDarkly adapter

Binds flag reads and writes to `ldcli` (`brew install ldcli`). The access token needs write level and lives in `~/.config/ldcli/config.yml` (`ldcli login`, or `ldcli config --set access-token <token>`) or in `LD_ACCESS_TOKEN`. Never print, echo or pass the token on a command line the agent writes; the user logs in. An SDK key (`LAUNCHDARKLY_SDK_KEY`) only evaluates flags, it cannot read or change their configuration.

The project and environment keys come from the repo's vocabulary, passed as `LD_PROJECT` and `LD_ENV` (Plannix: ask the user once; the environments are the dev, staging and production stages).

## Operations
| Operation | Command | Kind |
|---|---|---|
| list-flags | `ldcli flags list --project <p> --env <e> --output json` | read |
| get-flag | `scripts/ld-flag-get.sh <flag-key>` (variations, targeting state, fallthrough, rules) | read |
| evaluate | `curl` the product's own flags route, as the app does | read |
| set-fixed-value | `scripts/ld-flag-set.sh <flag-key> <value>` (turn targeting on, serve one variation to everybody) | write |
| turn-off | `ldcli flags update --semantic-patch --project <p> --flag <k> --data '{"environmentKey":"<e>","instructions":[{"kind":"turnFlagOff"}]}'` | write |

## Scripts (`scripts/`)
- `ld-flag-get.sh <flag-key>`: prints the variations (index, id, value) and the environment's `on`, `offVariation`, `fallthrough` and `rules`. Reads `LD_PROJECT` and `LD_ENV`.
- `ld-flag-set.sh <flag-key> <value>`: with `LD_DRY_RUN=1` it only validates the patch. Finds the variation whose value equals `<value>`, then, when a progressive rollout is running, stops its release through `ld-api.sh` (`PUT …/environments/<env>/releases/<id>/stop`, resolution `roll_back_all_phases_and_remove_pending_phases`, so the original variation serves in between), then sends one semantic patch (`turnFlagOn`, `updateFallthroughVariationOrRollout`). LaunchDarkly answers 409 to a fallthrough change while an automated release runs.
- `ld-api.sh <METHOD> <path> [json]`: authed REST call for what `ldcli` lacks (environment releases are a beta API, header `LD-API-Version: beta`). The token goes to curl through stdin. It refuses when no variation has that value, prints the flag before and after, and never prints the token. Run it with `LD_ENV=production` only after the user named production.

## Mechanics
- A write is a semantic patch: `ldcli flags update --semantic-patch --data '{"environmentKey":…,"comment":…,"instructions":[…]}'`. Always send a `comment` naming the reason.
- Reads are allowlisted. Every write prompts; a production write also needs the user's explicit go in the conversation.
- A **progressive rollout** (`fallthrough.progressiveRolloutConfig`) serves a variation to a growing share of contexts, chosen by hashing each context's key. It suits a boolean on/off flag evaluated per user. It does not suit a flag whose value is itself a percentage, read once with a single fixed context: that one context lands in one bucket, so the answer stays at the control value until its bucket is reached. Serve one fixed variation and move the number by hand. Plannix: `start-rollout-percent` is read with the context `start-rollout`, and its ramp is 1 → 10 → 50 → 100 by hand.
- After any write, verify through the product's own route, not the dashboard: Plannix `curl -s "https://<api-host>/public-api/flags?anonymous_id=start-rollout"`.
