---
title: "Requirement: REQ-003 - Reject a time later than its commit"
summary: "Check 6 allows 5 seconds of skew and names the line, the logged time, and the commit time."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Reject a time later than its commit

**Feature:** 0000746-build-log-check-fixes
**Source:** US-003
**Priority:** must-have

## User Story

As a maintainer, I read a finding for a time later than its commit, so that no invented time ships.

## Functional Requirements
- Check 6 of `build-log-check.mjs` fails a logged time more than 5 seconds after the committer time of its line.
- For an uncommitted line, the check compares the time with the current clock, with the same 5 seconds.
- The finding names the line number, the logged time, and the commit or clock time.

## Acceptance Criteria
- [ ] AC-1: a time 60 seconds after its commit fails
  - Given a committed line timed 60 seconds after its commit
  - When the check runs
  - Then it exits 1 with a finding for that line
- [ ] AC-2: a time at, before, or within the skew passes
  - Given committed lines timed before, at, and 5 seconds after their commit
  - When the check runs
  - Then it exits 0
- [ ] AC-3: the finding names both times
  - Given a failing line
  - When the check prints the finding
  - Then it holds the line number, the logged time, and the commit time

## Dependencies
- The `## Decisions` row on clock skew in the initiative chart.
