---
title: "Requirement: REQ-001 - Pre-commit prose check"
summary: "Each phase text tells the agent to run the prose check on a new record before its first commit."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Pre-commit prose check

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000896-prose-check-friction
**Source:** US-001 (0000686, 0000703)
**Priority:** should-have

## User Story

As the agent, I run the prose check on each new record before its first commit. The commit hook then rejects nothing.

## Functional Requirements

- The orchestrator text, the plan skill, the implement skill, the validate skill, and the ship text each hold one sentence.
- The sentence tells the phase to run `node ravintio-zero/scripts/prose-check.mjs check --files {new records}` after it writes a record and before it commits.
- Existing lines keep their text, so no pin or frozen line breaks.

## Acceptance Criteria

- [ ] AC-1: Sentence in five texts
  - Given the five phase texts
  - When a suite greps each for the sentence
  - Then each holds the command with `--files`
- [ ] AC-2: Base lines kept
  - Given the frozen orchestrator lines
  - When `test-0000151-req-011` runs
  - Then it passes
- [ ] AC-3: Cap kept
  - Given the skill line cap of 1720
  - When the cap suites run
  - Then they pass

## Dependencies

- None.
