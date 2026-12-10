import json, os

plugins = {
    'leo-shared': {
        'name': 'leo-shared',
        'description': "Leo's core skills plugin: agent behavior rules, engineer roles, repo concepts, and superpowers stand-ins.",
        'skills': ['./skills/']
    },
    'leo-guardians': {
        'name': 'leo-guardians',
        'description': "Leo's guard plugin: SessionStart/PreToolUse/Stop hooks, workflow guards, and Biome GritQL lint plugins.",
        'skills': []
    },
    'leo-registry': {
        'name': 'leo-registry',
        'description': 'Registry and repo vocabulary: the alias table that binds every dependency alias to a plugin, the modules map, and the repo concepts and keys. Depends on nothing; every other plugin depends on it.',
        'skills': ['./skills/']
    },
    'leo-adapters': {
        'name': 'leo-adapters',
        'description': "Adapters for outside tools: vendor-neutral ports (tracker, support inbox, error monitor) and one adapter skill per product (Linear, Intercom, Sentry) that binds a port to that product's MCP tools.",
        'skills': ['./skills/']
    },
    'leo-comms': {
        'name': 'leo-comms',
        'description': 'Communication skills: write a handoff note for a human teammate, draft team-channel messages and transactional email copy, and build slide decks as Claude artifacts.',
        'skills': ['./skills/']
    },
    'leo-librarian': {
        'name': 'leo-librarian',
        'description': 'Librarian skills: docs governance — every doc produced is saved in docs/raw_sources/ as the source of truth, and the curate-wiki process reads from raw_sources to keep the wiki updated.',
        'skills': ['./skills/']
    },
    'leo-admin': {
        'name': 'leo-admin',
        'description': "Admin skills for the plugin owner: user-invoked commands (hotfix, ship, promote, backport and more, each with disable-model-invocation: true) and the owner's personal working preferences.",
        'skills': ['./commands/', './skills/']
    },
    'leo-shared': {
        'name': 'leo-shared',
        'description': 'Soft skills that sit outside the role hierarchy and every agent can rely on: agent behavior rules, engineer roles, repo concepts, superpowers stand-ins, and manager onboarding/playbook.',
        'skills': ['./skills/']
    },
    'leo-ctpo': {
        'name': 'leo-ctpo',
        'description': 'Tech Lead / EM skills: size changes (tier S/M/L), route and brief work, coordinate code review; spec-driven development lifecycle; policy/exec refactoring.',
        'skills': ['./skills/']
    },

    'leo-qa': {
        'name': 'leo-qa',
        'description': 'Quality assurance skills: independent verification before completion, test architecture and layers, test suite auditing, QA sign-off gate before shipping.',
        'skills': ['./skills/']
    },
    'leo-product': {
        'name': 'leo-product',
        'description': 'Product team skills: leo-pm (idea to PRD to tracker), leo-pm-reviewer (PRD review), leo-design (canvas specs, UI motion, prototypes, user journeys, UX rules), leo-design-reviewer (leo-design critique), leo-eng (backend and frontend code), leo-eng-reviewer (convention audit, frontend load speed). PM and leo-head-of-product impersonate all roles.',
        'skills': ['./skills/']
    },
    'leo-prod-ops': {
        'name': 'leo-prod-ops',
        'description': 'Product operate & support skills: analytics tracking audit, support articles, error tracker triage, Dependabot, hotfix — codebase-wide audits and cleanups.',
        'skills': ['./skills/']
    },
    'leo-platform': {
        'name': 'leo-platform',
        'description': 'Platform and release skills: SST stage ops, cloud infrastructure management, ship PRs, promotion PRs, git flow release, back-port, retarget branch, persisted schema migration — platform/release manager for prod deployments.',
        'skills': ['./skills/']
    },
    'leo-dev-ex': {
        'name': 'leo-dev-ex',
        'description': 'DevEx skills: improve agent capabilities, set context, change model mix, codebase health (monorepo, declutter), enforcement discovery.',
        'skills': ['./skills/']
    },
}

for pname, pdata in plugins.items():
    pdir = f'plugins/{pname}/.claude-plugin'
    os.makedirs(pdir, exist_ok=True)
    manifest = {
        '$schema': 'https://agent-plugins.org/schemas/1.0.0/plugin.schema.json',
        'name': pdata['name'],
        'version': '0.1.0',
        'description': pdata['description'],
        'author': {'name': 'Leo'},
        'license': 'MIT',
        'skills': pdata['skills']
    }
    with open(f'{pdir}/plugin.json', 'w') as f:
        json.dump(manifest, f, indent=2)
        f.write('\n')
    print(f'Created {pdir}/plugin.json')
