# Generator templates

Install artifacts for the two generators this skill drives. Keep templates in their original location; never copy them by hand, run the installer.

| Generator | Script | Template (repo root) | Installer id |
|---|---|---|---|
| Module | `gen:module` | `scripts/setup/prereqs/templates/module-generator` | `module-generator` |
| Event-sourced subdomain | `gen:es-module` | `scripts/setup/prereqs/templates/es-module-generator` | `es-module-generator` |

`es-module-generator` specializes `module-generator`: it requires it and reuses `scripts/gen-module/derive-names.ts`. Installing the ES generator installs the module generator too.

Install with `scripts/leo-install.py install <id>` (run from the target repo). It never overwrites existing files. Execution steps: `new-module-execution.md` (module) and `es-module.md` (event-sourced).
