import json, os

plugins = {
    'leo-shared-core': {
        'name': 'leo-shared-core',
        'description': 'Leos infrastructure plugin: hooks, rules, agents, bin scripts, settings, prerequisites, and shared cross-role skills.',
        'skills': ['./skills/']
    },
    'leo-orchestrator-plan': {
        'name': 'leo-orchestrator-plan',
        'description': 'Orchestrator skills: plan, size, route and brief changes; spec-driven development lifecycle; policy/exec refactoring.',
        'skills': ['./skills/']
    },
    'leo-product-ideate': {
        'name': 'leo-product-ideate',
        'description': 'Product ideation skills: turn ideas into PRDs and tracker work.',
        'skills': ['./skills/']
    },
    'leo-product-build': {
        'name': 'leo-product-build',
        'description': 'Product build & ship skills: spec-driven coding, debug/verify, hygiene gate, ship PRs, promotion PRs.',
        'skills': ['./skills/']
    },
    'leo-product-operate': {
        'name': 'leo-product-operate',
        'description': 'Product operate & support skills: analytics tracking audit, support articles.',
        'skills': ['./skills/']
    },
    'leo-shared-verify': {
        'name': 'leo-shared-verify',
        'description': 'Shared verification skills: preflight checks, pre-PR hygiene gate, test writing conventions.',
        'skills': ['./skills/']
    },
    'leo-designer': {
        'name': 'leo-designer',
        'description': 'Designer hand skills: canvas spec, design critique review, UI motion, prototype design, user journey flow, UX rules.',
        'skills': ['./skills/']
    },
    'leo-factory-infra': {
        'name': 'leo-factory-infra',
        'description': 'AI factory infrastructure skills: improve skills, change model mix, infrastructure management.',
        'skills': ['./skills/']
    },

    'leo-product-review': {
        'name': 'leo-product-review',
        'description': 'Product code review skills: convention audit, frontend load speed — reviews what the coder hand produces.',
        'skills': ['./skills/']
    },
    'leo-factory-review': {
        'name': 'leo-factory-review',
        'description': 'Factory codebase review skills: test suite audit, monorepo health check, session prompt audit, repo declutter cleanup — codebase health oversight.',
        'skills': ['./skills/']
    },
    'leo-maintainer-operate': {
        'name': 'leo-maintainer-operate',
        'description': 'Maintainer skills: error tracker triage, Dependabot, customer-support-facing ops.',
        'skills': ['./skills/']
    },
    'leo-shared-commands': {
        'name': 'leo-shared-commands',
        'description': 'User-invoked commands only: add rule, hotfix, ship, promote, backport, pre-PR gate, and more. Each command sets disable-model-invocation: true.',
        'skills': ['./commands/']
    }
}

    'leo-factory-improve': {
        'name': 'leo-factory-improve',
        'description': 'AI factory improve skills: improve agent capabilities, set context for agents, change model mix.',
        'skills': ['./skills/']
    },
    'leo-factory-watch': {
        'name': 'leo-factory-watch',
        'description': 'AI factory watch skills: track DORA cycle time, infrastructure spend, LLM-judged agent run quality.',
        'skills': ['./skills/']
    },
    'leo-factory-self': {
        'name': 'leo-factory-self',
        'description': 'AI factory self-improvement skills: agent PRs, factory definition stored in code.',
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
