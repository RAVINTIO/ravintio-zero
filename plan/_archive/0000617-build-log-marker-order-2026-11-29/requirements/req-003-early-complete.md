---
title: "Requirement: REQ-003 - Early Complete"
summary: "build-log-check.mjs fails a Complete line timed before the first commit of its phase artefacts."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Early Complete

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000617-build-log-marker-order
**Source:** US-003
**Priority:** must-have

## User Story

As the ship gate, I fail a `Complete: P{n}` line before the phase artefacts, so that a phase cannot close early.

## Functional Requirements
- The check reads each `Complete: P{n}` line for n from 1 to 4.
- The artefact paths for P1, P2, and P3 match check 10. The P4 path is `plan/changelog`, because ship writes the changelog before it runs the check and writes the archive after.
- The check finds the first commit after the one that added the log that touches those paths.
- A `Complete:` time more than one minute before that commit is a finding that names the phase and the line number.
- A phase with no such commit has no finding. A log outside git skips the check.

## Acceptance Criteria
- [ ] AC-1: A Complete before its artefacts fails
  - Given a log in a git repository where the time of `Complete: P4` precedes the first commit under `plan/changelog`
  - When the check runs
  - Then it exits 1 and prints a finding that names P4 and the line of the `Complete:` line
- [ ] AC-2: A Complete after its artefacts passes
  - Given a log where the time of `Complete: P4` follows that commit
  - When the check runs
  - Then it prints no early-complete finding
- [ ] AC-3: A phase with no artefact commit passes
  - Given a log where a phase has a `Complete:` line and no artefact commit
  - When the check runs
  - Then it prints no early-complete finding for that phase

## Dependencies
- Check 10 of `build-log-check.mjs`, whose artefact paths this check reuses.
