---
title: "Requirement: REQ-003 - Ready read-back"
summary: "initiative-ready.mjs --pr reads the ready file back and prints Ready only if it holds the PR number."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Ready read-back

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000657-retrospective-in-every-step
**Source:** US-003
**Priority:** must-have

## User Story

As a maintainer, I want a step to read `ready` back before it replies `Ready:`, so that a missing file never stops the driver.

## Functional Requirements
- After the rename in `--pr` mode, the helper reads the file back.
- It prints `I-D Advance: Ready: PR #{n}` only if the file holds the PR number.
- Otherwise it prints one line to stderr, exits 1, and prints no `Ready:` line.
- The helper keeps its symlink refusals and mode 600.

## Acceptance Criteria
- [ ] AC-1: Read-back passes
  - Given a control folder and `--pr 42`
  - When the helper runs
  - Then it prints `I-D Advance: Ready: PR #42` and exits 0
- [ ] AC-2: Read-back fails
  - Given a control folder where the file reads back without the PR number
  - When the helper runs with `--pr 42`
  - Then it exits 1 and prints no `Ready:` line
- [ ] AC-3: Security kept
  - Given a symlinked control folder
  - When the helper runs
  - Then it refuses, exits 1, and writes no file

## Dependencies
- none
