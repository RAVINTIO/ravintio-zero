---
title: "Requirement: REQ-003 - Isolation"
summary: "A run leaves no file outside its temp folders and leaves the person's Codex home unchanged."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Isolation

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000640-codex-end-to-end-test
**Source:** US-003
**Priority:** must-have

## User Story

As a maintainer, I run the test on my machine, so that it leaves my Codex home and my files unchanged.

## Functional Requirements
- The script makes the workspace at a fixed path, `/tmp/ravintio-codex-e2e` by default and `--workdir DIR` when given. It refuses a path that exists.
- The script copies `auth.json` from the person's Codex home into the temp `CODEX_HOME` with mode 600. It never prints it.
- A trap removes the workspace and the temp folders on exit and on a stop signal.
- The script records a checksum of the person's Codex home files before the run and compares it after.

## Acceptance Criteria
- [ ] AC-1: Home unchanged
  - Given the person's Codex home holds `config.toml` and `auth.json`
  - When the run ends
  - Then the checksums match their values before the run, and the check passes
- [ ] AC-2: Cleanup
  - Given the run created a workspace and temp folders
  - When the run ends or a stop signal arrives
  - Then none of those folders exist
- [ ] AC-3: Existing path
  - Given the workspace path already exists
  - When the maintainer runs the script
  - Then the script prints `FAIL:`, deletes nothing, and exits 1

## Dependencies
- None.
