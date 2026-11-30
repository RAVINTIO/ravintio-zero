---
title: "Skill evaluation standards"
summary: "The local runner that scores fixed briefs, the rule that it never runs in CI, and the score formula."
status: "active"
version: "0.1.0"
---
# Skill evaluation standards

Read this file when you change a skill and want a before-and-after score. The script `ravintio-zero/scripts/eval-run.mjs` drives fixed briefs through the pipeline and prints a score per brief.

## Command

```bash
node ravintio-zero/scripts/eval-run.mjs --yes
```

The runner reads every `*.md` file in `ravintio-zero/scripts/eval-briefs/`, in name order. The folder holds three briefs. It clones the repo at `HEAD` once for each brief into the output folder. It then runs `claude -p` in the clone with the brief as the prompt.

| Option | Effect |
|--------|--------|
| `--yes` | Confirms the model calls. Without it the runner prints the brief count and exits 2. |
| `--briefs {dir}` | Reads briefs from another folder. |
| `--out {dir}` | Keeps the clones and results in this folder. The default is a new folder in the system temp folder. |
| `--repo {dir}` | Clones this repo. The default is the repo that holds the working folder. |
| `--claude {command}` | Names the command to run. The default is `claude`. |
| `--claude-args "{args}"` | Adds arguments after the prompt, such as a permission mode. |
| `--timeout {seconds}` | Fails a brief that runs longer. The default is 3600. |

## Local only

The suite runs locally on request, on the maintainer's own Claude account. It never runs in CI.

- If the environment sets `CI` or `GITHUB_ACTIONS`, the runner exits 2 before it starts any command.
- If you omit `--yes`, the runner exits 2 before it starts any command.
- The pack holds no workflow job that runs the runner.
- The runner reads and writes no credential. The `claude` command uses your own login.

Each brief starts a full pipeline run, so each one costs paid model calls.

## Score

The runner scores each run from `ravintio-zero/scripts/workflow-metrics.mjs`. The metrics are in `workflow-governance-standards.md`.

- The score is 100 minus 20 for each breach, with a floor of 0.
- A failed run scores 0. A run fails in any of these cases:
  - The command exits non-zero.
  - The command times out.
  - The run leaves no run folder with a `build-log.md`.
- The run folder is a new folder in the clone's `plan/_archive/`, or `plan/current/` if the run did not ship.

The score tracks workflow breaches. It does not grade the quality of the built feature.

## Compare a skill change

1. Commit or stash your work, so `HEAD` holds the skill text you want to score.
2. Run the command and save the table.
3. Change the skill, commit, and run the command again.
4. Compare the two tables brief by brief.

A model run varies from one run to the next. Repeat a run before you trust a small difference.
