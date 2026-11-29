---
title: "Requirement: REQ-003 - Merge a head that passes both checks"
summary: "A head with no plan/current and an archived build report merges as before."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Merge a head that passes both checks

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000615-queue-refuses-unarchived-plan
**Source:** US-002
**Priority:** must-have

## User Story

As the queue, I merge a head that holds the archive build report and no `plan/current/`, so that the check blocks only unarchived runs.

## Functional Requirements
- A head that passes both checks follows the existing path: base merge, version set, CI wait, and squash.
- The existing queue suites keep their results. Each fixture step branch commits an archive build report.

## Acceptance Criteria
- [ ] AC-1: Clean head merges
  - Given a PR head with no `plan/current/` and a `build-report.md` in `plan/_archive/{feature-id}-{date}/`
  - When the queue runs
  - Then the queue exits 0 and the PR merges into the base branch
- [ ] AC-2: Existing suites pass
  - Given each fixture step branch commits an archive build report
  - When the queue suites run
  - Then every suite that passed before the change still passes

## Dependencies
- REQ-001 and REQ-002.
