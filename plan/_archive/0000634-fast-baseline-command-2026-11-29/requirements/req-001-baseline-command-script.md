---
title: "Requirement: REQ-001 - Baseline command script"
summary: "A script prints the baseline command from product.yml, or the pack suite command."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Baseline command script

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000634-fast-baseline-command
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I name the baseline command in `product.yml`, so that a script prints it for every phase.

## Functional Requirements
- `node ravintio-zero/scripts/baseline-command.mjs` reads `baselineCommand` from `product.yml` in the current folder.
- The script prints the value on one line and exits 0.
- If the key is absent, the script prints `RAVINTIO_TEST_QUIET=1 bash ravintio-zero/tests/run-tests.sh` and exits 0.
- If the key holds a blank value, the script prints one line to stderr and exits 1.
- A `--file {path}` flag reads another file.

## Acceptance Criteria
- [ ] AC-1: Named command
  - Given a `product.yml` with `baselineCommand: "go test ./..."`
  - When the script runs
  - Then it prints `go test ./...` and exits 0
- [ ] AC-2: Default command
  - Given a `product.yml` with no `baselineCommand` key
  - When the script runs
  - Then it prints the pack suite command and exits 0
- [ ] AC-3: Blank value
  - Given a `product.yml` with `baselineCommand: ""`
  - When the script runs
  - Then it prints one line to stderr, prints nothing to stdout, and exits 1

## Dependencies
- None

## Input Validation

- [ ] Input source: `product.yml` in the current folder
- [ ] Allowed character pattern: any text on one line, the script prints it and runs nothing
- [ ] maximum length: 1000 characters, the script rejects a longer value
- [ ] Failure behaviour: exit 1 with one stderr line, and the caller falls back to the pack suite
- [ ] Logging policy: the script never logs the value
