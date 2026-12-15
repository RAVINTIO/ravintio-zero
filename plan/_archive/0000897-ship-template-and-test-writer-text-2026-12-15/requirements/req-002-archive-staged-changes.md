---
title: "Requirement: REQ-002 - Archive with staged changes"
summary: "Ship Step 4 commits plan/current changes before the archive."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Archive with staged changes

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000897-ship-template-and-test-writer-text
**Source:** US-002 (0000852)
**Priority:** should-have

## User Story

As a step session, I commit `plan/current` changes before the archive, so that no archive command fails.

## Functional Requirements

- Step 4 tells the agent to commit every change under `plan/current/` before the copy.
- The literal-path rule for `git add` stays unchanged.

## Acceptance Criteria

- [ ] AC-1: Commit rule
  - Given the ship skill
  - When a suite reads Step 4
  - Then it holds the commit rule before the copy rule's removal
- [ ] AC-2: Staged change
  - Given a repository with a staged change to `plan/current/build-log.md`
  - When a suite runs the documented order
  - Then the copy, the stage command, and the removal all exit 0

## Dependencies

- None.
