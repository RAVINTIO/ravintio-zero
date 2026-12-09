---
title: "Requirement: REQ-006 - Pipeline wait exits on a conflict"
summary: "pipeline-wait.mjs exits 2 at once on a conflicting PR."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-006 - Pipeline wait exits on a conflict

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000840-driver-watcher-report-stops
**Source:** US-004
**Priority:** must-have

## User Story

As a step, I leave the pipeline wait on a conflicting PR, so that I do not lose an hour. (0000838)

## Functional Requirements
- Each poll reads `mergeable` of the branch's open PR with `gh pr view`. On `CONFLICTING` it exits 2 with `pipeline-wait: conflict: PR #{n} conflicts with its base`.
- A PR that reads `UNKNOWN` or `MERGEABLE`, a read that fails, and a branch with no PR leave the wait as it is.
- The ship skill tells the step to merge the initiative branch on exit 2, push, and run the wait again.
- The usage text lists exit 2 for a conflict as well as bad usage.

## Acceptance Criteria
- [ ] AC-1: A conflict exits within one poll
  - Given a stub `gh` whose PR reads `CONFLICTING`
  - When the wait runs with a one-second poll
  - Then it exits 2 within one poll and the line names the PR
- [ ] AC-2: Other states keep waiting
  - Given a PR that reads `UNKNOWN`, and a stub run that finishes as success
  - When the wait runs
  - Then it exits 0 as before
- [ ] AC-3: The ship skill names the exit
  - Given the ship skill
  - When a suite reads the wait step
  - Then it says to merge the initiative branch on exit 2 and push again

## Dependencies
- None.
