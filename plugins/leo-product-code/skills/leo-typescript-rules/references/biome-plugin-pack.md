# biome-plugin-pack

## Detection

`grep -lE 'leo-no-as-cast|leo-no-undefined-assignment' biome.json biome.jsonc 2>/dev/null`

## Where to place

`<repo>/biome-plugins/`; registered in a top-level `plugins` array of `biome.json`.

## Template

`$PLUGIN/biome-plugins/` (every `.grit` rule, with fixtures and `test.sh`); installed by `bin/leo-install.py biome-pack`, not by copying a template folder. (keep templates in their original location; they are install artifacts)

## Adapt

`--threshold N` (default 500): rules with more existing hits than N are left unregistered for new-code-only adoption.

## How to implement

`python3 "$PLUGIN/bin/leo-install.py" biome-pack [--biome <binary>] [--threshold 500]`. Apply any `MANUAL:` line it prints by hand (config with comments, or an existing top-level `plugins`). Scope path-sensitive rules with `overrides[].includes`.

## Verify

`echo 'export const x = 1 as number;' > probe.ts && biome lint probe.ts` (inside the repo) reports a plugin diagnostic.

