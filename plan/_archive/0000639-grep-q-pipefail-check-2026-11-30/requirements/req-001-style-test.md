---
title: "Requirement: REQ-001 - Style test for grep -q under pipefail"
summary: "A style test fails on a pipe into grep -q in a suite that sets pipefail."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Style test for grep -q under pipefail

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000639-grep-q-pipefail-check
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I run the suite, so that a new `| grep -q` in a suite that sets `pipefail` fails the run.

## Functional Requirements
- The test scans every `*.sh` file under its own `tests/` folder, including `helpers/` and `regression/`.
- A file counts only if it sets `pipefail` on a line that starts with `set` and holds `pipefail`.
- A line is a hit if it holds `| grep` followed by an option cluster that has `q`, or the long forms `--quiet` and `--silent`.
- The test lists each hit as `{file}:{line}` and fails unless the line sits in the reviewed list.
- The reviewed list sits in the test. It keys each row by file and line text, and it holds a reason.
- A reviewed row that matches no line fails the test.
- The test skips its own file.

## Acceptance Criteria
- [ ] AC-1: new hit fails
  - Given a planted suite that sets `pipefail` and holds `printf x | grep -q x`
  - When the scan runs on the planted folder
  - Then the scan lists the file and line and exits non-zero
- [ ] AC-2: safe forms pass
  - Given a planted suite with `grep -q` on a file, `grep x >/dev/null` in a pipe, and a pipe into `grep -q` in a file with no `pipefail`
  - When the scan runs
  - Then the scan lists no hit
- [ ] AC-3: stale exception fails
  - Given a reviewed row whose line text no longer exists
  - When the scan runs
  - Then the scan fails and names the row

## Dependencies
- None.
