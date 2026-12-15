---
title: "Requirement: REQ-004 - The baseline output goes in $TMPDIR"
summary: "Start action 4 names a mktemp folder in $TMPDIR for the baseline output, and gate-write stays as strict as today."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - The baseline output goes in $TMPDIR

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000886-guard-advice-and-hook-false-positives
**Source:** US-003
**Priority:** should-have

## User Story

As a step session, I write the baseline output in `$TMPDIR`, so that `gate-write` does not block it before the design exists. (0000682)

## Functional Requirements
- Rule `p0-start-baseline` tells the step to save the output in a `mktemp -d` folder in `$TMPDIR`.
- The rule says `gate-write` blocks a path in the worktree, such as `.t/baseline.out`, until the design lists it.
- `gate-write` stays unchanged.

## Acceptance Criteria
- [ ] AC-1: The rule names `$TMPDIR`
  - Given `orchestrator-p0-start-actions.md`
  - When a suite reads the rule `p0-start-baseline`
  - Then the text names `mktemp -d` and `$TMPDIR`
- [ ] AC-2: The rule names the cause
  - Given the same rule
  - When a suite reads it
  - Then the text says `gate-write` blocks a worktree path before the design exists
- [ ] AC-3: The hook still blocks
  - Given a step session with no `design.md`
  - When a Bash call redirects into `.t/baseline.out` in the worktree
  - Then `gate-write` exits 2

## Dependencies
- None.
