# Settings installer

plugins cannot ship permissions, model or theme. `python3 scripts/setup/leo-install-settings.py [--target PATH] [--dry-run]` sets only the leaf keys in `scripts/setup/settings/leo-settings.template.json` (default `~/.claude/settings.json`), backs the file up before a change, writes atomically, writes nothing on a no-op or dry run, and refuses unparsable JSON, and follows a symlinked target so the link stays a link.
  `agent: leo-router:leo-router` makes the tech lead the default agent of every session (the `leo-router` plugin must be installed at user scope). `permissions.defaultMode: auto` is a permission posture and `model`/`theme`/`editorMode` overwrite per-machine choices, so run the installer with `--dry-run` first.
  Installer backups (`settings.json.bak-<ts>`) are full copies and can contain env secrets from the original file, so delete old ones.
