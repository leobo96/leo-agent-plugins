# New module execution

Command mechanics behind the `leo-product-eng-scaffold-backend-module` policy. `SKILL.md` carries the scaffolding rules; this file carries the exact shell invocations.

## Step 0 — Generator present

Look for a `gen:module` script in the root `package.json` and `scripts/gen-module.ts`. If missing, install the `module-generator` prerequisite with this skill's `scripts/leo-install.py` (it copies the generator into `scripts/`) and add `"gen:module": "pnpm exec tsx scripts/gen-module.ts"` to the root scripts. It never overwrites existing files. The templates target the Pattern B layout (`modules/<name>/internal/{core,implementations}`); adapt the import roots in `scripts/gen-module/templates.ts` once, before the first run.

## Step 1 — Run the generator with --help

Run the repo's `gen:module` script with `--help` (via its Package manager, e.g. `pnpm gen:module --help`) for the current flags. Do not restate them from memory: the script is the source of truth.

## Step 2 — Ask for module name

Ask for the module name (kebab, plural) if `$ARGUMENTS` is empty. Confirm the derived entity name and id prefix the script prints.

## Step 3 — Run the generator

Run the generator. Do not pass `--yes` unless the user already approved the derived names.

## Step 4 — Walk the wiring checklist

Walk the printed wiring checklist one numbered step at a time. The DI steps make the module reachable; the infra step needs a real table before anything works at runtime.

## Step 5 — Typecheck

Run the repo's `Typecheck command`, scope per `Typecheck policy` when the wiring is done.
