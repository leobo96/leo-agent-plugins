#!/usr/bin/env python3
"""Merge the portable settings template into a Claude Code settings file.

  leo-install-settings.py [--target PATH] [--template PATH] [--hooks | --hooks-only] [--dry-run]

Plugins cannot carry permissions, model or theme, so this sets just the leaf keys listed in
`scripts/setup/settings/leo-settings.template.json` (nested objects are merged leaf by leaf, so siblings such
as permissions.allow survive). Keys outside the template are never touched. A no-op run and
--dry-run write nothing and create no backup. A real change backs the file up first, then
writes through a temp file in the same directory and an atomic rename.
--hooks also registers the guard hooks from `plugins/leo-guardians/hooks/hooks.settings.json` (script paths resolved to this
checkout), adding only commands the target does not already register. Use `--target .claude/settings.local.json` for one repo.
Default target: ~/.claude/settings.json.
"""
import argparse
import copy
import json
import os
import shutil
import sys
import tempfile
import time

SETUP = os.path.dirname(os.path.abspath(__file__))
MISSING = object()


def read_json_object(path, what):
    try:
        with open(path) as handle:
            data = json.load(handle)
    except ValueError as error:
        sys.exit(f"refusing: {what} {path} is not valid JSON ({error})")
    if not isinstance(data, dict):
        sys.exit(f"refusing: {what} {path} is not a JSON object")
    return data


def leaves(node, prefix=()):
    for key, value in node.items():
        if isinstance(value, dict):
            yield from leaves(value, prefix + (key,))
        else:
            yield prefix + (key,), value


def current_value(settings, path):
    node = settings
    for key in path:
        if not isinstance(node, dict) or key not in node:
            return MISSING
        node = node[key]
    return node


def set_value(settings, path, value):
    node = settings
    for key in path[:-1]:
        child = node.setdefault(key, {})
        if not isinstance(child, dict):
            sys.exit(f"refusing: {'.'.join(path)} needs '{key}' to be an object, found {type(child).__name__}")
        node = child
    node[path[-1]] = value


def plan_changes(settings, template):
    changes = []
    for path, wanted in leaves(template):
        have = current_value(settings, path)
        if have is not MISSING and have == wanted and type(have) is type(wanted):
            continue
        changes.append((path, have, wanted))
    return changes


def describe(path, have, wanted):
    name = ".".join(path)
    if have is MISSING:
        return f"ADD {name} = {json.dumps(wanted)}"
    return f"CHANGE {name}: {json.dumps(have)} -> {json.dumps(wanted)}"


def load_hook_template():
    hooks_dir = os.path.join(os.path.dirname(os.path.dirname(SETUP)), "plugins", "leo-guardians", "hooks")
    with open(os.path.join(hooks_dir, "hooks.settings.json")) as handle:
        text = handle.read().replace("${LEO_HOOKS_DIR}", hooks_dir).replace("${LEO_SETUP_DIR}", SETUP)
    return json.loads(text)["hooks"]


def registered_commands(groups):
    commands = set()
    for group in groups:
        if not isinstance(group, dict) or not isinstance(group.get("hooks"), list):
            continue
        commands.update(hook.get("command") for hook in group["hooks"] if isinstance(hook, dict))
    return commands


def add_hooks(settings, wanted):
    added = []
    hooks = settings.setdefault("hooks", {})
    if not isinstance(hooks, dict):
        sys.exit("refusing: hooks must be an object")
    for event, groups in wanted.items():
        existing = hooks.setdefault(event, [])
        if not isinstance(existing, list):
            sys.exit(f"refusing: hooks.{event} must be a list, found {type(existing).__name__}")
        known = registered_commands(existing)
        for group in groups:
            fresh = [hook for hook in group.get("hooks", []) if hook.get("command") not in known]
            if not fresh:
                continue
            match = next((item for item in existing
                          if isinstance(item, dict) and isinstance(item.get("hooks", []), list)
                          and item.get("matcher") == group.get("matcher")), None)
            if match is None:
                existing.append({**{key: value for key, value in group.items() if key != "hooks"}, "hooks": fresh})
            else:
                match.setdefault("hooks", []).extend(fresh)
            added += [(event, hook["command"]) for hook in fresh]
        if not existing:
            del hooks[event]
    if not hooks:
        del settings["hooks"]
    return added


def make_backup(target):
    stamp = time.strftime("%Y%m%d-%H%M%S")
    backup = f"{target}.bak-{stamp}"
    counter = 0
    while os.path.exists(backup):
        counter += 1
        backup = f"{target}.bak-{stamp}-{counter}"
    shutil.copy2(target, backup)
    return backup


def write_atomic(target, settings):
    directory = os.path.dirname(os.path.abspath(target))
    mode = os.stat(target).st_mode & 0o777 if os.path.exists(target) else 0o600
    handle, temp_path = tempfile.mkstemp(prefix=".leo-settings-", suffix=".tmp", dir=directory)
    try:
        with os.fdopen(handle, "w") as stream:
            json.dump(settings, stream, indent=2, ensure_ascii=False)
            stream.write("\n")
        os.chmod(temp_path, mode)
        os.replace(temp_path, target)
    except BaseException:
        if os.path.exists(temp_path):
            os.unlink(temp_path)
        raise


def main():
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    parser.add_argument("--target", default=os.path.expanduser("~/.claude/settings.json"))
    parser.add_argument("--template", default=os.path.join(SETUP, "settings", "leo-settings.template.json"))
    parser.add_argument("--hooks", action="store_true", help="also register the guard hooks")
    parser.add_argument("--hooks-only", action="store_true", help="register the guard hooks and skip the template keys")
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args()
    args.target = os.path.realpath(args.target)

    template = {} if args.hooks_only else read_json_object(args.template, "template")
    args.hooks = args.hooks or args.hooks_only
    exists = os.path.exists(args.target)
    settings = read_json_object(args.target, "target") if exists else {}

    changes = plan_changes(settings, template)
    merged = copy.deepcopy(settings)
    for path, _have, wanted in changes:
        set_value(merged, path, wanted)
    hook_changes = add_hooks(merged, load_hook_template()) if args.hooks else []
    if not changes and not hook_changes:
        print(f"no changes: {args.target} already matches the template")
        return
    for change in changes:
        print(describe(*change))
    for event, command in hook_changes:
        print(f"ADD hook {event}: {command}")
    if args.dry_run:
        print("dry run: nothing written")
        return

    if exists:
        print(f"BACKUP {make_backup(args.target)}")
    os.makedirs(os.path.dirname(os.path.abspath(args.target)), exist_ok=True)
    write_atomic(args.target, merged)
    print(f"WROTE {args.target} ({len(changes)} key(s), {len(hook_changes)} hook(s))")
    if hook_changes:
        print(f"NOTE the hooks point at this checkout ({os.path.dirname(SETUP)}). If you move or delete it the guards stop working without any error: re-run this script from the new location.")


if __name__ == "__main__":
    main()
