---
title: "Requirement: REQ-004 - Driver waits for the run"
summary: "The driver queues a green archived PR only after the pipeline run finished."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - Driver waits for the run

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000880-closing-push-waits-for-the-pipeline-run
**Source:** US-003
**Priority:** must-have

## User Story

As the driver, I wait for the pipeline run, so that a partial check list cannot pass. (0000812)

## Functional Requirements
- `greenArchivedPr` in `initiative-run.mjs` lists `headRefOid` and, after every check passed and no file sits under `plan/current/`, runs `pipeline-wait.mjs --branch feat/{feature-id} --sha {headRefOid}`.
- Only exit 0 returns the PR number. Any other exit, or a script that cannot run, returns an empty string and the resume rule applies.
- `RAVINTIO_PIPELINE_WAIT_BIN` replaces the script path. The wait gets `PIPELINE_WAIT_SECONDS=60`, so the driver never blocks for an hour.
- The script gets its arguments as an array and never through a shell.

## Acceptance Criteria
- [ ] AC-1: A finished run queues the PR
  - Given a green archived PR and a wait stub that exits 0
  - When the driver checks the PR
  - Then it returns the PR number and passes the branch and commit to the wait
- [ ] AC-2: A failed or open run keeps the resume
  - Given a green archived PR and a wait stub that exits 1
  - When the driver checks the PR
  - Then it returns an empty string
- [ ] AC-3: A missing script keeps the resume
  - Given a green archived PR and a wait script path that does not exist
  - When the driver checks the PR
  - Then it returns an empty string

## Dependencies
- None.
