import json, os

plugins = {
    'leo-core': {
        'name': 'leo-core',
        'description': 'Leos infrastructure plugin: hooks, rules, agents, bin scripts, settings, prerequisites, and shared cross-role skills.',
        'skills': ['./skills/']
    },
    'leo-orchestrator': {
        'name': 'leo-orchestrator',
        'description': 'Orchestrator skills: plan, size, route and brief changes; spec-driven development lifecycle; policy/exec refactoring.',
        'skills': ['./skills/']
    },
    'leo-ideation': {
        'name': 'leo-ideation',
        'description': 'Product ideation skills: turn ideas into PRDs and tracker work.',
        'skills': ['./skills/']
    },
    'leo-implementation': {
        'name': 'leo-implementation',
        'description': 'Product build & ship skills: spec-driven coding, debug/verify, hygiene gate, ship PRs, promotion PRs.',
        'skills': ['./skills/']
    },
    'leo-deployment': {
        'name': 'leo-deployment',
        'description': 'Product operate & support skills: analytics tracking audit, support articles.',
        'skills': ['./skills/']
    },
    'leo-verification': {
        'name': 'leo-verification',
        'description': 'Shared verification skills: preflight checks, pre-PR hygiene gate, test writing conventions.',
        'skills': ['./skills/']
    },
    'leo-designer': {
        'name': 'leo-designer',
        'description': 'Designer hand skills: canvas spec, design critique review, UI motion, prototype design, user journey flow, UX rules.',
        'skills': ['./skills/']
    },
    'leo-coder': {
        'name': 'leo-coder',
        'description': 'Coder hand skills: DDD/CQRS/FCIS backend, app routing, React components, frontend API layer, serverless backend.',
        'skills': ['./skills/']
    },
    'leo-reviewer': {
        'name': 'leo-reviewer',
        'description': 'Reviewer sidecar skills: convention audit, CI failure fixer, frontend load speed, monorepo health check, test suite audit, session prompt audit, repo declutter cleanup.',
        'skills': ['./skills/']
    },
    'leo-factory': {
        'name': 'leo-factory',
        'description': 'AI factory infrastructure skills: improve skills, change model mix, infrastructure management.',
        'skills': ['./skills/']
    },
    'leo-maintainer': {
        'name': 'leo-maintainer',
        'description': 'Maintainer skills: error tracker triage, Dependabot, customer-support-facing ops.',
        'skills': ['./skills/']
    },
    'leo-commands': {
        'name': 'leo-commands',
        'description': 'User-invoked commands only: add rule, hotfix, ship, promote, backport, pre-PR gate, and more. Each command sets disable-model-invocation: true.',
        'skills': ['./commands/']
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
