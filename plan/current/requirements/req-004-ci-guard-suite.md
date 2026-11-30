---
title: "Requirement: REQ-004 - CI guard suite"
summary: "A CI suite checks the safety rules of the e2e script with no model call."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - CI guard suite

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000640-codex-end-to-end-test
**Source:** US-004
**Priority:** should-have

## User Story

As a maintainer, I want CI to check the script's safety rules, so that no edit adds a bypass or a CI run.

## Functional Requirements
- `test-0000640-codex-e2e-script.sh` reads the script as text and runs `bash -n` on it. It starts no `codex` process.
- The suite fails if the script holds `--dangerously-bypass-hook-trust`.
- The suite fails if a workflow file or a runner names the script, or if the script sits where `run-tests.sh` finds it.
- The suite fails if the two test trees hold different copies of the script.

## Acceptance Criteria
- [ ] AC-1: Bypass flag
  - Given a copy of the script that holds `--dangerously-bypass-hook-trust`
  - When the suite checks it
  - Then the suite fails
- [ ] AC-2: Not in CI
  - Given the workflows and runners
  - When the suite searches them for `test-codex-setup`
  - Then it finds no match
- [ ] AC-3: Mirror
  - Given the script in both test trees
  - When the suite compares them
  - Then the two files are identical

## Dependencies
- REQ-001 to REQ-003 for the script.
