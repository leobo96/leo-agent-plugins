# leo-personal-life

Personal-life tooling that does not belong in the coding plugin.

| Skill | What it does |
|---|---|
| `leo-terminal-todoist` | Todoist tasks, projects, labels and comments through the official `td` CLI |
| `leo-terminal-notion` | Notion pages, data sources and files through the official `ntn` CLI |
| `leo-tech-resume-writer` | Technical resumes for SWE, PM, data and DevOps roles |
| `leo-resume-ats-optimizer` | ATS compatibility, keyword match and formatting fixes |
| `leo-cover-letter-writer` | Cover letters built from a resume and a job description |
| `leo-archify` | Architecture, workflow, sequence, dataflow, lifecycle/state, ERD, class, tree, timeline, and waterfall diagrams as explorable standalone HTML |

## Tools the skills suggest

The two CLI skills expect the tools to be installed and authenticated once; they never store credentials themselves.

## Vendored archive tooling

`tools/archive/` contains `leo-apply-renames.py` and `leo-renames.tsv` — the repo's skill/command rename-and-reference-rewrite migration tooling, copied from the root `archive/` folder. It is idempotent: run `python3 tools/archive/leo-apply-renames.py <path>... [--dry-run]` on this plugin or any repo that vendors it.

```sh
# Todoist
npm install --global @todoist/cli
td auth login

# Notion
curl -fsSL https://ntn.dev | bash   # or: npm install --global ntn
ntn login
```

Headless runs use `td auth token <token>` and `NOTION_API_TOKEN`; keep both in a secret store, never in the repo.

## Third-party skills

The three resume skills are vendored from [paramchoudhary/resumeskills](https://github.com/paramchoudhary/resumeskills) under MIT. See `THIRD-PARTY.md`; each skill keeps its upstream `LICENSE`.
