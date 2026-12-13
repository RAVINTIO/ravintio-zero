---
title: "Requirement: REQ-008 - initiative-queue.mjs refuses a flag as the base"
summary: "The check passes the base to git after an end-of-options marker and rejects a leading dash."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-008 - initiative-queue.mjs refuses a flag as the base

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000883-ids-stay-unique-during-a-run
**Source:** US-005
**Priority:** must-have

## User Story

As a pack maintainer, I rely on scripts that refuse unsafe input, so that a flag value does no harm. (0000811)

## Functional Requirements
- `initiative-queue.mjs check` rejects a `--base` value that starts with a dash. It exits 1 with a clear line.
- The `git diff` call passes `--end-of-options` before the base range.

## Acceptance Criteria
- [ ] AC-1: A flag value fails
  - Given `--base --output=x`
  - When the check runs
  - Then it exits 1, names the base value, and writes no file `x`
- [ ] AC-2: A normal base still works
  - Given a valid base ref
  - When the check runs
  - Then it behaves as it does today

## Dependencies
- None.
