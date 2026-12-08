#!/usr/bin/env python3
"""Generate behavior-eval cases (plugins/<plugin>/evals/<skill>-{fires,skips}) from cases.tsv.

Skills with disable-model-invocation get no fires case: the model cannot trigger them.
Run: python3 -I scripts/evals/generate-cases.py
Run the cases: cd plugins/<plugin> && claude plugin eval . --runs 3 --no-publish --trust-plugin --max-cost-usd 10
"""
import pathlib

HERE = pathlib.Path(__file__).resolve().parent
PLUGINS = HERE.parent.parent / "plugins"

FIRES = "---\nmax_turns: 10\nallowed_tools: [Read, Glob, Grep, Skill]\ntags: [trigger]\n---\n\n{prompt}\n"
SKIPS = "---\nmax_turns: 4\nallowed_tools: [Read, Glob, Grep, Skill]\ntags: [no-trigger]\n---\n\n{prompt}\n"
SKILL_USED = "---\ntype: tool_used\ntool: Skill\ninput_match: {skill}\nmin: 1\nweight: 1\n---\n"
NOT_USED = "---\ntype: tool_used\ntool: Skill\ninput_match: {skill}\nmin: 0\nmax: 0\nweight: 1\n---\n"

for line in (HERE / "cases.tsv").read_text().splitlines():
    plugin, skill, fires, skips = line.split("\t")
    root = PLUGINS / plugin / "evals"
    skill_md = (PLUGINS / plugin / "skills" / skill / "SKILL.md").read_text()
    user_invoked_only = "disable-model-invocation: true" in skill_md.split("\n---", 2)[0].splitlines()
    for suffix, prompt_tpl, prompt, grader_name, grader in (
        ("fires", FIRES, fires, "skill-used.md", SKILL_USED.format(skill=skill)),
        ("skips", SKIPS, skips, "skill-not-used.md", NOT_USED.format(skill=skill)),
    ):
        if suffix == "fires" and user_invoked_only:
            continue
        case = root / f"{skill}-{suffix}"
        (case / "graders").mkdir(parents=True, exist_ok=True)
        (case / "prompt.md").write_text(prompt_tpl.format(prompt=prompt))
        (case / "graders" / grader_name).write_text(grader)
print("done")
