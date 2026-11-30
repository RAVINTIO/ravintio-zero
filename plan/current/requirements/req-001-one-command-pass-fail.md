---
title: "Requirement: REQ-001 - One command prints pass or fail"
summary: "One command runs the Codex end-to-end test and prints PASS or FAIL for each check."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - One command prints pass or fail

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000640-codex-end-to-end-test
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I run one command, so that I see pass or fail for each Codex setup check.

## Functional Requirements
- `bash ravintio-zero/tests/e2e/test-codex-setup.sh` builds a temp repo and a temp `CODEX_HOME`, runs `setup.sh codex`, and runs `codex exec`.
- The script prints one `PASS:` or `FAIL:` line for each check and a final count.
- The script exits 1 if any check fails or a tool is missing, and 0 otherwise.
- The script runs at most 3 `codex exec` calls.

## Acceptance Criteria
- [ ] AC-1: Pass or fail line per check
  - Given `codex`, `node`, and a Codex sign-in exist
  - When the maintainer runs the script
  - Then each check prints one line that starts with `PASS:` or `FAIL:`, and the last line holds the counts
- [ ] AC-2: Skill check
  - Given setup installed the pack in `.agents/skills/`
  - When Codex answers the skills prompt
  - Then the check passes only if the answer names at least one RAVINTIO skill from that folder
- [ ] AC-3: Missing tool
  - Given `codex` is not on `PATH`
  - When the maintainer runs the script
  - Then the script prints one `FAIL:` line that names `codex`, makes no model call, and exits 1

## Dependencies
- REQ-003 for the isolation the run needs.
