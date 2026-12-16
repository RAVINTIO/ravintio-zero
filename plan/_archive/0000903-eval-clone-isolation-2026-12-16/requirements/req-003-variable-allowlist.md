---
title: "Requirement: REQ-003 - Variable allowlist"
summary: "Variable allowlist for the eval runner."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Variable allowlist

**Feature:** 0000903-eval-clone-isolation
**Source:** US-003
**Priority:** must-have

## User Story

As a maintainer, I give a brief only the variables it needs, so that it cannot read the rest.

## Functional Requirements

- Setup and each brief get the variables that the design lists.
- `--pass-env {name}` adds one variable by name.

## Acceptance Criteria

- [ ] AC-1: outside the list
  - Given a variable that the design does not list
  - When setup and a brief run
  - Then neither sees it
- [ ] AC-2: pass by name
  - Given `--pass-env NAME`
  - When a brief runs
  - Then the command sees `NAME`
- [ ] AC-3: dropped names
  - Given `--pass-env` with a token, Langfuse, initiative, step, or git location name
  - When the runner parses its arguments
  - Then it exits 2 and starts no command

## Dependencies

- `ravintio-zero/scripts/eval-run.mjs`
