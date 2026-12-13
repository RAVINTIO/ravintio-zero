---
title: "Requirement: REQ-001 - Queue recovers held runs"
summary: "When no check appears and every run of the head reads queued, the queue pushes one empty commit and waits again."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Queue recovers held runs

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000881-queue-check-reads-and-recovery
**Source:** US-001
**Priority:** must-have

## User Story

As the queue, I push one empty commit when every run of the head reads `queued`, so that the checks start.

## Functional Requirements
- When the no-check wait ends, the queue lists the runs of the head commit with `gh run list --commit {sha} --json databaseId,status`.
- If at least one run exists and every run reads `queued`, the queue pushes one empty commit to the PR branch and waits again.
- The queue does this once for each wait.
- If the second wait also lists no check, the queue stops. The stop line names the held run ids.
- If no run exists or any run has another status, the queue keeps the existing stop line.

## Acceptance Criteria
- [ ] AC-1: One recovery
  - Given a fake `gh` that lists no check and two `queued` runs, then lists a passing check after a new commit
  - When the queue waits for checks
  - Then the PR branch holds one new empty commit and the queue goes on to the merge
- [ ] AC-2: Second wait fails
  - Given a fake `gh` that lists no check and `queued` runs after the empty commit
  - When the second wait ends
  - Then the queue exits 1 and the stop line names the run ids
- [ ] AC-3: No runs listed
  - Given a fake `gh` that lists no check and an empty run list
  - When the wait ends
  - Then the queue exits 1 with `no CI checks appeared on PR #{n} within {s}s` and pushes no commit

## Dependencies
- None
