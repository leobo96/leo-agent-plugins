import json, os

plugins = {
    'leo-shared-core': {
        'name': 'leo-shared-core',
        'description': "Leo's infrastructure plugin: hooks, rules, agents, bin scripts, settings, prerequisites, and shared cross-role skills.",
        'skills': ['./skills/']
    },
    'leo-shared-commands': {
        'name': 'leo-shared-commands',
        'description': 'User-invoked commands only: add rule, hotfix, ship, promote, backport, pre-PR gate, and more. Each command sets disable-model-invocation: true.',
        'skills': ['./commands/']
    },
    'leo-orchestrator-plan': {
        'name': 'leo-orchestrator-plan',
        'description': 'Orchestrator skills: plan, size, route and brief changes; spec-driven development lifecycle; policy/exec refactoring.',
        'skills': ['./skills/']
    },
    'leo-orchestrator-review': {
        'name': 'leo-orchestrator-review',
        'description': 'Orchestrator review skills: preflight checks, pre-PR hygiene gate.',
        'skills': ['./skills/']
    },
    'leo-product-qa': {
        'name': 'leo-product-qa',
        'description': 'Quality assurance skills: independent verification before completion, test architecture and layers, test suite auditing, QA sign-off gate before shipping.',
        'skills': ['./skills/']
    },
    'leo-orchestrator-helpers': {
        'name': 'leo-orchestrator-helpers',
        'description': "Bring your own orchestrator: layer Leo's personal orchestrator on a repo's own one, resolve conflicts once, and get a session-start warning when the repo orchestrator changed. Optional.",
        'skills': ['./skills/']
    },
    'leo-product-design-ui': {
        'name': 'leo-product-design-ui',
        'description': 'Designer UI/UX skills: canvas spec, UI motion, prototype design, user journey flow, UX rules.',
        'skills': ['./skills/']
    },
    'leo-product-design-review': {
        'name': 'leo-product-design-review',
        'description': 'Designer review hand skill: design critique review — audited by reviewer sidecar.',
        'skills': ['./skills/']
    },
    'leo-product-review': {
        'name': 'leo-product-review',
        'description': 'Product code review skills: convention audit, frontend load speed — reviews what the coder hand produces.',
        'skills': ['./skills/']
    },
    'leo-product-ideate': {
        'name': 'leo-product-ideate',
        'description': 'Product ideation skills: turn ideas into PRDs and tracker work.',
        'skills': ['./skills/']
    },
    'leo-product-code': {
        'name': 'leo-product-code',
        'description': 'Product build skills: spec-driven coding, DDD/CQRS backend, React components, frontend API layer, app routing, serverless backend, TypeScript/Zod conventions, coding principles, satellite app hand-off.',
        'skills': ['./skills/']
    },
    'leo-product-operate': {
        'name': 'leo-product-operate',
        'description': 'Product operate & support skills: analytics tracking audit, support articles, repo declutter cleanup, error tracker triage, Dependabot, hotfix, monorepo health check — codebase-wide audits and cleanups.',
        'skills': ['./skills/']
    },
    'leo-platform': {
        'name': 'leo-platform',
        'description': 'Platform and release skills: CI failure fixing, SST stage ops, cloud infrastructure management, ship PRs, promotion PRs, git flow release, back-port, retarget branch, persisted schema migration — platform/release manager for prod deployments.',
        'skills': ['./skills/']
    },
    'leo-platform-improve': {
        'name': 'leo-platform-improve',
        'description': 'Platform improve skills: improve agent capabilities, set context for agents, change model mix.',
        'skills': ['./skills/']
    },
    'leo-platform-self': {
        'name': 'leo-platform-self',
        'description': 'Platform self-improvement skills: agent PRs, platform definition stored in code.',
        'skills': ['./skills/']
    }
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
