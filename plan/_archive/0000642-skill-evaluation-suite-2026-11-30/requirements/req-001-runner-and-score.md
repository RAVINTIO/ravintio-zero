---
title: "Requirement: REQ-001 - Runner and score"
summary: "One command drives each fixed brief through the pipeline and prints a score per brief."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Runner and score

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000642-skill-evaluation-suite
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I run one command over at least 3 fixed briefs, so that I get a score for each brief.

## Functional Requirements
- `node ravintio-zero/scripts/eval-run.mjs --yes` reads every `*.md` file in `ravintio-zero/scripts/eval-briefs/`, in name order.
- For each brief, the runner clones the repo at `HEAD` into `{out}/{brief}/repo` and runs the `claude` command there with the brief as the prompt.
- The `--claude` option names the command, and `--out` names the output folder.
- After the run, the runner finds the run folder in the clone, runs `workflow-metrics.mjs` on it, and reads the `Breaches:` line.
- The score is 100 minus 20 for each breach, with a floor of 0. A failed run scores 0.
- A run fails when the command exits non-zero or leaves no run folder with a `build-log.md`.
- The runner prints a table with the columns Brief, Score, and Result, one row per brief, and exits 0 when it scored every brief.

## Acceptance Criteria
- [ ] AC-1: Score per brief
  - Given a stub `claude` that writes a run folder with a clean build log
  - When the runner runs over three briefs with `--yes`
  - Then the table has three rows, each with a score of 100
- [ ] AC-2: Breaches lower the score
  - Given a stub whose build log holds two `Blocked:` lines
  - When the runner scores that brief
  - Then the row shows a score of 80
- [ ] AC-3: A failed run scores 0 and the rest continue
  - Given a stub that exits 1 for the second brief only
  - When the runner runs
  - Then the second row shows 0 and the other rows show their scores

## Dependencies
- none
