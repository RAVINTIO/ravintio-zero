---
title: "Requirement: REQ-002 - Runner options and results file"
summary: "The runner takes skill, model, ref, and Langfuse options and writes results.json."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Runner options and results file

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000643-langfuse-skill-evaluation
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I name the skill, the model, and the ref, so that each run carries its tags and its cost.

## Functional Requirements
- `eval-run.mjs` accepts `--skill {name}`, `--model {name}`, `--ref {ref}`, `--langfuse`, and `--langfuse-module {path}`.
- The default skill is `ravintio-orchestrator`. The default model label is `default`.
- `--ref` checks out that ref in each clone before the run. The skill commit is the last commit in the clone that touched `ravintio-zero/skills/{skill}`. If none exists, it is `HEAD` of the clone.
- `--model` adds `--model {name}` to the `claude` arguments. The runner always adds `--output-format json`.
- The runner reads `total_cost_usd`, `num_turns`, and the four `usage` token counts from the JSON output. A field that is absent or unreadable becomes null.
- The runner reads the criteria count from `verification-report.md` in the run folder. It counts table rows whose Outcome cell reads `verified` as met, and every row with an Outcome cell as the total.
- The runner writes `results.json` in the output folder. It holds the skill, skill commit, model, ref, and one object per brief with `name`, `score`, `note`, `criteria`, `toolCalls`, `tokens`, and `costUsd`.
- With `--langfuse`, the runner checks the keys and loads the client before it runs any brief. If a key is missing or the package is absent, it exits 2 with no model call. The message names the missing variables and never prints a value.
- After the table prints, the runner reports to Langfuse. A report failure prints one line with no key value and does not change the exit code.

## Acceptance Criteria
- [ ] AC-1: options reach the clone, the command, and the results file
  - Given a stub for `claude` and `--skill s --model m --ref r`
  - When the runner runs
  - Then the stub gets `--model m` and `--output-format json`
  - And `results.json` holds the skill, the skill commit at `r`, and the model
- [ ] AC-2: usage and criteria reach the results file
  - Given a stub that prints result JSON with cost, turns, and usage, and a run folder with a verification report
  - When the runner runs
  - Then each brief row holds `costUsd`, `toolCalls`, `tokens`, and `criteria`
  - And output that is not JSON gives null for the first three
- [ ] AC-3: a missing key stops the run before any model call
  - Given `--langfuse` and no `LANGFUSE_SECRET_KEY`
  - When the runner runs
  - Then it exits 2 and the stub makes no call
  - And the message names `LANGFUSE_SECRET_KEY`

## Dependencies
- REQ-001 for the reporter.
- `eval-run.mjs` from feature 0000642.
