---
title: "Requirement: REQ-004 - Restart keeps tracked changes"
summary: "The restart merge commits uncommitted tracked changes before it merges the initiative tip."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - Restart keeps tracked changes

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000881-queue-check-reads-and-recovery
**Source:** US-004
**Priority:** should-have

## User Story

As the driver, I commit uncommitted tracked changes before the restart merge, so that the merge runs and the changes stay.

## Functional Requirements
- Before `mergeTip` runs `coordinator-merge.mjs`, the driver checks `git status --porcelain --untracked-files=no` in the worktree.
- If the status lists a change, the driver commits it with the subject `{feature-id}: Save step changes before the restart merge`.
- The driver prints `I-C Run: Saved: step {n} committed uncommitted tracked changes before the merge`.
- The commit never discards a change. A failed commit stops the run with the existing `Blocked:` form.

## Acceptance Criteria
- [ ] AC-1: Edit kept
  - Given a step worktree with one own commit, one uncommitted tracked edit, and a newer tip
  - When the driver restarts the step
  - Then the step branch holds a commit with the edit, the merge takes the tip, and the saved line prints
- [ ] AC-2: Clean worktree unchanged
  - Given a worktree with no uncommitted tracked change
  - When the driver merges the tip
  - Then no extra commit exists and no saved line prints
- [ ] AC-3: Failed commit stops
  - Given a worktree where the commit fails
  - When the driver tries to save the changes
  - Then the driver stops with `I-C Run: Blocked: step {n} worktree could not merge the initiative branch`

## Dependencies
- None
