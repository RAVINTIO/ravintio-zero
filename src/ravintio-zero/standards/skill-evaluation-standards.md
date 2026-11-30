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

## Name the skill, model, and ref

| Option | Effect |
|--------|--------|
| `--skill {name}` | Names the skill under test. The default is `ravintio-orchestrator`. |
| `--model {name}` | Passes `--model {name}` to `claude` and labels the run. The default label is `default`. |
| `--ref {ref}` | Checks out this ref in each clone before the run. The default is `HEAD`. |

The runner always adds `--output-format json` to the `claude` arguments. It reads the cost, the turns, and the token counts from that output. A field it cannot read stays `null`.

## Rubric items

Each brief has five rubric items.

| Item | Source |
|------|--------|
| `workflow` | The score from the section above. |
| `criteria` | The rows of `verification-report.md` with the outcome `verified`, as a share of all rows. |
| `tool_calls` | `num_turns` from the `claude` output. |
| `tokens` | The sum of the input, output, and cache token counts. |
| `cost_usd` | `total_cost_usd` from the `claude` output. |

The runner writes every item to `results.json` in the output folder. The file also holds the skill, its commit, the model, and the ref. The skill commit is the last commit in the clone that touched `ravintio-zero/skills/{skill}`.

## Compare two runs

```bash
node ravintio-zero/scripts/eval-compare.mjs {folder-a} {folder-b}
```

The command reads `results.json` in each folder. It prints each rubric item for each brief with both values side by side. It also prints the cost for each brief. It needs no server and no key. To compare two skill commits, run the runner twice with `--ref`. To compare two models, run it twice with `--model`.

## Send traces to Langfuse

Pass `--langfuse` to send one trace for each brief to a Langfuse server. Each trace carries the tags `skill:{name}`, `commit:{sha}`, and `model:{name}`, and one Langfuse score for each rubric item. The runner also fills the dataset `ravintio-skill-evaluation`, with one dataset run for each skill commit and model.

1. Install Langfuse with the local install guide in `docs/langfuse-local-install.md`.
2. Install the package once with `npm ci --prefix ravintio-zero/scripts/eval-langfuse`.
3. Export `LANGFUSE_PUBLIC_KEY` and `LANGFUSE_SECRET_KEY`. Set `LANGFUSE_BASEURL` if the server is not at the package default.

The runner reads the keys from the environment only. It never prints, logs, or writes a key. It redacts a key in any error line. If a key is missing, the runner exits 2 before it starts any command. A failed upload prints one line and keeps the scores and `results.json`. The option `--langfuse-module {path}` loads the client from another module, which the tests use.
