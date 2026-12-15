---
title: "Requirement: req-005 - Local git settings and shell expansion cannot hide a change"
summary: "Local git settings and shell expansion cannot hide a change."
status: "active"
version: "0.1.0"
---
# Requirement: req-005 - Local git settings and shell expansion cannot hide a change

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000894-docs-pass-and-validate-order
**Source:** US-004
**Priority:** should-have

## User Story

As a step agent, I rely on `suite-reuse.mjs` to refuse an untrusted run, so that P3 never reuses a stale run.

## Functional Requirements

- The script turns off replace refs and `core.fsmonitor` for each git call.
- The implement and validate skills pass the suite command to `sh -c` in single quotes.

## Acceptance Criteria

- [ ] AC-1: Replace ref ignored
  - Given a repository with a replace ref that hides a changed file
  - When the check runs
  - Then it sees the change and prints `run:`
- [ ] AC-2: fsmonitor ignored
  - Given a repository whose `core.fsmonitor` reports no change
  - When the check runs
  - Then it sees the change and prints `run:`
- [ ] AC-3: No outer expansion
  - Given the clean-clone command in the implement and validate skills
  - When a reader checks the quoting
  - Then the command is `sh -c '{command}'` in single quotes

## Dependencies

- Backlog entry 0000776, gaps 3 and 4.
