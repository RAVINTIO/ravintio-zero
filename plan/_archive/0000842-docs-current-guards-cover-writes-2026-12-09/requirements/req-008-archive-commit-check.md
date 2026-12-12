---
title: "Requirement: REQ-008 - Ship checks that the archive commit holds the archive"
summary: "A script fails an archive commit that removes plan/current/ and adds nothing under plan/_archive/, and ship runs it before the commit."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-008 - Ship checks that the archive commit holds the archive

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000842-docs-current-guards-cover-writes
**Source:** US-005
**Priority:** should-have

## User Story

As a maintainer, I get a ship check on the archive commit. A failed stage command then never leaves a commit with no run record. (0000831)

## Functional Requirements
- A new script `archive-check.mjs` reads `git diff --cached --name-status`. It exits 1 if the index deletes a path under `plan/current/` and adds no path under `plan/_archive/`.
- Ship Step 4 stages the archive folder before it removes `plan/current/`, and runs the script before the commit.
- The script exits 0 when the index deletes nothing under `plan/current/`.
- Ship Step 4 states that a non-zero exit stops the commit in both run modes.

## Acceptance Criteria
- [ ] AC-1: A removal with no archive fails
  - Given a fixture repo whose index deletes `plan/current/design.md` and adds no archive file
  - When `archive-check.mjs` runs
  - Then it exits 1 and names the missing archive
- [ ] AC-2: A removal with an archive passes
  - Given a fixture index that deletes `plan/current/design.md` and adds `plan/_archive/x/design.md`
  - When `archive-check.mjs` runs
  - Then it exits 0
- [ ] AC-3: An index with no removal passes
  - Given a fixture index that changes `docs/about.md` only
  - When `archive-check.mjs` runs
  - Then it exits 0

## Dependencies
- None.
