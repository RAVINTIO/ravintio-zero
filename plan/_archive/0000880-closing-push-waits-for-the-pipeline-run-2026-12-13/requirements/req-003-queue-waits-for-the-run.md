---
title: "Requirement: REQ-003 - Queue waits for the run"
summary: "The merge queue calls pipeline-wait.mjs after its check wait."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Queue waits for the run

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000880-closing-push-waits-for-the-pipeline-run
**Source:** US-003
**Priority:** must-have

## User Story

As the queue, I wait for the pipeline run, so that a partial check list cannot pass. (0000812)

## Functional Requirements
- `waitForChecks` in `merge-queue.mjs` runs `pipeline-wait.mjs --branch {head branch} --sha {head commit}` after every listed check passed.
- Exit 0 lets the queue go on. Exit 1 or 2 stops the queue with the last line of the wait.
- `MQ_PIPELINE_WAIT_BIN` replaces the script path, as `GH_BIN` replaces `gh`. The wait gets `PIPELINE_WAIT_SECONDS` from `MQ_TIMEOUT_MS`.
- The script gets its arguments as an array and never through a shell.

## Acceptance Criteria
- [ ] AC-1: A finished run lets the queue merge
  - Given every listed check passed and a wait stub that exits 0
  - When the queue runs
  - Then it merges the PR and passes the head branch and commit to the wait
- [ ] AC-2: A failed run stops the queue
  - Given every listed check passed and a wait stub that exits 1 with `pipeline-wait: failed`
  - When the queue runs
  - Then it stops, merges nothing, and names the wait line
- [ ] AC-3: A conflict stops the queue
  - Given every listed check passed and a wait stub that exits 2 with `pipeline-wait: conflict`
  - When the queue runs
  - Then it stops, merges nothing, and names the wait line

## Dependencies
- None.
