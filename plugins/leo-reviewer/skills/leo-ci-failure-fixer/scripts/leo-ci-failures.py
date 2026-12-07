#!/usr/bin/env python3
"""List the failing CI jobs of a commit, a run or a pull request.

  leo-ci-failures.py [--sha SHA | --run RUN_ID | --pr NUMBER]
                     [--repo OWNER/REPO] [--json]

Prints one failing job per line: <job name>\t<job id>\t<url>. With --json it
prints the same records as a JSON array. Exit code 0 when the query succeeded
(even when nothing failed), 1 on error.

Why a script and not a prompt: the lookup is deterministic, and the ids it
returns (the job ids `gh run view --log-failed --job` needs) are easy to get
wrong by hand. The check-runs API sees a pushed commit's runs immediately,
while `gh run list --commit` can lag about two minutes after a push.
"""
import argparse
import json
import os
import re
import subprocess
import sys
from typing import NoReturn

JOB_URL_RE = re.compile(r"/actions/runs/(\d+)/job/(\d+)")


def fail(message: str) -> NoReturn:
    print(f"ERROR: {message}", file=sys.stderr)
    raise SystemExit(1)


def run(args: list[str], check: bool = True) -> str:
    """Run a command and return its stdout. Exits with the error on failure."""
    try:
        result = subprocess.run(args, capture_output=True, text=True)
    except FileNotFoundError:
        fail(f"{args[0]} is not installed")
    if check and result.returncode != 0:
        detail = (result.stderr or result.stdout or "").strip().splitlines()
        fail(f"{' '.join(args[:3])} failed: {detail[-1] if detail else result.returncode}")
    return result.stdout


def gh_json(args: list[str]) -> dict:
    """Return the JSON object a gh command prints on stdout."""
    out = run(["gh", *args])
    try:
        parsed = json.loads(out)
    except ValueError:
        fail(f"gh {' '.join(args[:3])} did not print JSON")
    if not isinstance(parsed, dict):
        fail(f"gh {' '.join(args[:3])} did not print a JSON object")
    return parsed


def gh_paged_json(path: str) -> list[dict]:
    """Return the merged list of check_runs across every page of a gh api call."""
    out = run(["gh", "api", path, "--paginate"])
    decoder = json.JSONDecoder()
    docs: list = []
    index = 0
    while index < len(out):
        while index < len(out) and out[index].isspace():
            index += 1
        if index >= len(out):
            break
        try:
            doc, index = decoder.raw_decode(out, index)
        except ValueError:
            fail("gh api returned output that is not JSON")
        docs.append(doc)
    runs: list[dict] = []
    for doc in docs:
        if isinstance(doc, list):
            runs.extend(item for item in doc if isinstance(item, dict))
        elif isinstance(doc, dict):
            runs.extend(item for item in doc.get("check_runs", []) or [] if isinstance(item, dict))
    return runs


def resolve_repo(explicit):
    """Return OWNER/REPO for the current directory unless one was given."""
    if explicit:
        return explicit
    try:
        return run(["gh", "repo", "view", "--json", "nameWithOwner", "-q", ".nameWithOwner"]).strip()
    except RuntimeError:
        fail("not inside a GitHub repository; pass --repo OWNER/REPO")


def job_url(repo: str, url: str, run_id: str = "", job_id: str = "") -> str:
    """Return the check run's url, or build one from the run and job ids."""
    if url:
        return url
    if run_id and job_id:
        return f"https://github.com/{repo}/actions/runs/{run_id}/job/{job_id}"
    return ""


def failures_for_sha(repo: str, sha: str) -> list[dict]:
    """Failing check runs of a commit, with the job id parsed out of the url."""
    records = []
    for run in gh_paged_json(f"repos/{repo}/commits/{sha}/check-runs"):
        if run.get("conclusion") != "failure":
            continue
        url = str(run.get("details_url") or "")
        match = JOB_URL_RE.search(url)
        run_id, job_id = (match.group(1), match.group(2)) if match else ("", "")
        records.append({
            "name": str(run.get("name") or ""),
            "job_id": job_id or str(run.get("id") or ""),
            "run_id": run_id,
            "url": job_url(repo, url, run_id, job_id),
        })
    return records


def failures_for_run(repo: str, run_id: str) -> list[dict]:
    """Failing jobs of one workflow run."""
    payload = gh_json(["run", "view", run_id, "--repo", repo, "--json", "jobs"])
    jobs = payload.get("jobs") or []
    records = []
    for job in jobs:
        if not isinstance(job, dict) or job.get("conclusion") != "failure":
            continue
        job_id = str(job.get("databaseId") or "")
        records.append({
            "name": str(job.get("name") or ""),
            "job_id": job_id,
            "run_id": str(run_id),
            "url": job_url(repo, str(job.get("url") or ""), str(run_id), job_id),
        })
    return records


def head_sha_of_pr(repo: str, number: str) -> str:
    """The head commit sha of a pull request."""
    payload = gh_json(["pr", "view", str(number), "--repo", repo, "--json", "headRefOid"])
    sha = str(payload.get("headRefOid") or "").strip()
    if not sha:
        fail(f"pull request {number} has no head commit")
    return sha


def main():
    parser = argparse.ArgumentParser(
        description="List the failing CI jobs of a commit, a run or a pull request.")
    parser.add_argument("--sha", help="commit sha (default: HEAD)")
    parser.add_argument("--run", help="workflow run id")
    parser.add_argument("--pr", help="pull request number")
    parser.add_argument("--repo", help="OWNER/REPO (default: the current repository)")
    parser.add_argument("--json", action="store_true", help="print JSON instead of TSV")
    args = parser.parse_args()

    repo = resolve_repo(args.repo)

    if args.run:
        records = failures_for_run(repo, args.run)
    elif args.pr:
        records = failures_for_sha(repo, head_sha_of_pr(repo, args.pr))
    else:
        sha = args.sha
        if not sha:
            sha = run(["git", "rev-parse", "HEAD"]).strip()
        records = failures_for_sha(repo, sha)

    if args.json:
        print(json.dumps(records, indent=2))
        return

    if not records:
        print(f"No failing CI jobs for {repo}.")
        return
    for record in records:
        print(f"{record['name']}\t{record['job_id']}\t{record['url']}")


if __name__ == "__main__":
    main()
