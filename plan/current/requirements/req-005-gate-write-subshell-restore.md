---
title: "Requirement: REQ-005 - gate-write subshell restore"
summary: "gate-write restores the folder from before a subshell when the subshell closes."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-005 - gate-write subshell restore

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000643-langfuse-skill-evaluation
**Source:** US-005
**Priority:** must-have

## User Story

As a maintainer, I rely on `gate-write` to check a write after a subshell `cd` against the real folder. It then allows only what the design lists.

## Functional Requirements
- In `shellTargets`, a `cd` inside a subshell changes the folder only until the subshell closes. Then `shellTargets` restores the folder from before the subshell.
- The change lands in `ravintio-zero/hooks/enforcement/gate-write.mjs` and its mirror under `src/ravintio-zero/`.
- The change narrows the guard. It widens nothing. The hook checks each target in the folder with the restore and in the folder without it, and both must pass.
- ADR-0372 no longer names the subshell case as a known limit. Risk R-004 of feature 0000661 no longer reads as a known limit. The comment above `shellTargets` drops the limit.
- Each test tree holds a regression test. See the acceptance criteria.

## Acceptance Criteria
- [ ] AC-1: a subshell `cd` does not leak
  - Given a design that lists `src/` and not `a.txt` at the root
  - When the command is `(cd src); echo x > a.txt`
  - Then the hook blocks the write with exit code 2
- [ ] AC-2: a `cd` in the same shell still counts
  - Given a design that lists `src/`
  - When the command is `cd src && echo x > a.txt`
  - Then the hook passes the write with exit code 0
- [ ] AC-3: the write inside the subshell still counts for the subshell
  - Given a design that lists `src/` and not `b.txt` at the root
  - When the command is `(cd src && echo x > a.txt); echo y > b.txt`
  - Then the hook checks `a.txt` as `src/a.txt` and blocks `b.txt` at the root

- [ ] AC-4: the restore allows nothing new
  - Given a command with a `)` that closes no subshell, such as one inside `${...}`
  - When the folder without the restore holds a path outside the design
  - Then the hook blocks the write with exit code 2

## Dependencies
- ADR-0372 from feature 0000661.
