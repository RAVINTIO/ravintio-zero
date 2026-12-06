---
title: "Requirement: REQ-003 - callers wait"
summary: "Activation, I-D Advance, and the ship skill call the pipeline wait."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - callers wait

**Feature:** 0000748-advance-waits-for-pipeline
**Source:** US-006
**Priority:** must-have

## User Story

As a coordinator, I get the same wait at activation and at I-D Advance, so that no merge follows a partial check list.

## Functional Requirements

- `initiative-activate.mjs` runs `pipeline-wait.mjs` after its check watch if the repo holds `.github/workflows/ravintio.yml`.
- A new rule `rm-advance-pipeline-wait` in I-D Advance runs the wait after each check watch. Rule `rm-advance-ready` requires its exit 0 for the closing push.
- Rule `rm-ship-initiative-ready` in the ship skill names the wait.

## Acceptance Criteria

- [ ] AC-1: activation blocks on a failed wait
  - Given a repo with the pipeline workflow and a wait that exits non-zero
  - When activation runs
  - Then it prints a `Blocked:` line and merges nothing
- [ ] AC-2: activation merges after the wait, or skips it without a workflow
  - Given a passing wait, or a repo with no pipeline workflow
  - When activation runs
  - Then it merges, and it reads `gh run list` only in the repo with the workflow
- [ ] AC-3: the text names the wait
  - Given the roadmap standards and the ship skill
  - When a step reads the advance rules
  - Then both name `pipeline-wait.mjs` before `ready`, and the two pack trees match

## Dependencies

- REQ-001
