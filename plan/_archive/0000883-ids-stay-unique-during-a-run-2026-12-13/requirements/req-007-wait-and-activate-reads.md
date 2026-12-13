---
title: "Requirement: REQ-007 - The workflow file read and the poll"
summary: "pipeline-wait and initiative-activate read the workflow file safely, and the poll has a floor."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-007 - The workflow file read and the poll

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000883-ids-stay-unique-during-a-run
**Source:** US-005
**Priority:** must-have

## User Story

As a pack maintainer, I rely on scripts that refuse unsafe input, so that a symlink does no harm. (0000811)

## Functional Requirements
- `pipeline-wait.mjs` runs `lstat` on the workflow file. It requires a regular file of less than 64 KB. Any other result exits 1 with a `pipeline-wait: failed` line.
- `initiative-activate.mjs` tests the workflow file with `lstat`, so a dangling symlink counts as present and the wait runs.
- `pipeline-wait.mjs` clamps `PIPELINE_WAIT_POLL` to at least 1 second.

## Acceptance Criteria
- [ ] AC-1: An unsafe workflow file fails
  - Given a workflow file that is a symlink, or that holds more than 64 KB
  - When `pipeline-wait.mjs` runs
  - Then it exits 1 with a `pipeline-wait: failed` line and reads no run list
- [ ] AC-2: A dangling symlink still waits
  - Given a dangling symlink at the workflow path
  - When `initiative-activate.mjs` reaches the wait
  - Then it runs the wait and does not skip it
- [ ] AC-3: A tiny poll value gets the floor
  - Given `PIPELINE_WAIT_POLL=1e-9` and a fake `gh` that logs each call
  - When the script polls for 3 seconds
  - Then the fake logs at most 4 calls

## Dependencies
- None.
