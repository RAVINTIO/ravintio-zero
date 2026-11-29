---
title: "Requirement: REQ-002 - Require the archived build report"
summary: "The queue stops when the PR head holds no build report in the step's archive folder."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Require the archived build report

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000615-queue-refuses-unarchived-plan
**Source:** US-002
**Priority:** must-have

## User Story

As the queue, I stop when the head holds no `plan/_archive/{feature-id}-*/build-report.md`, so that a run with no archive never merges.

## Functional Requirements
- The queue reads the feature id from the chart row of the step.
- The head must hold a path of the form `plan/_archive/{feature-id}-{date}/build-report.md`.
- If no path matches, the queue stops with `step {n} PR #{k} has no archived build report. Archive the run before the merge.` The driver adds the `I-D Advance: Blocked:` prefix.
- A stop makes no commit, no push, and no `gh pr merge` call.

## Acceptance Criteria
- [ ] AC-1: No archive report
  - Given a PR head with no `plan/current/` and no archive build report
  - When the queue runs for that step and PR
  - Then the queue exits 1 and prints the missing-report message
- [ ] AC-2: Another feature's report
  - Given a head whose archive holds a build report for a different feature id
  - When the queue runs
  - Then the queue stops, because the archive folder name does not start with the step's feature id

## Dependencies
- REQ-001 sets the position of the check.
