---
title: "Requirement: REQ-003 - Live probe script"
summary: "A script runs a real claude -p session and reports push, mktemp, and blocked-write results."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Live probe script

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000621-working-step-sandbox
**Source:** US-003
**Priority:** must-have

## User Story

As a maintainer, I run a probe script, so that I see push, `mktemp`, and blocked-write results for the installed Claude Code version.

## Functional Requirements
- The script is `ravintio-zero/scripts/step-sandbox-probe.mjs`. It builds the same `--settings` value as the driver.
- It prints the installed Claude Code version first.
- It then prints one line for each check: `push`, `mktemp`, `write-tmp`, and `write-home`. Each line holds `PASS` or `FAIL`.
- `push` pushes `probe/{feature-id}` to `origin` and deletes it in the same run. A cleanup runs on every exit.
- `mktemp` makes a folder under the step temp folder. `write-tmp` and `write-home` expect the write to fail.
- The script prints no socket path, key, or token. It exits 0 when all four checks pass and 1 otherwise.
- A `CLAUDE_BIN` variable replaces the `claude` command, so a test can use a stub.

## Acceptance Criteria
- [ ] AC-1: One line per check
  - Given a stub `claude` that reports every check as passed
  - When the probe runs
  - Then it prints the version and the four lines, and exits 0
- [ ] AC-2: A failed check fails the probe
  - Given a stub `claude` that reports the push as failed
  - When the probe runs
  - Then the `push` line holds `FAIL` and the exit status is 1
- [ ] AC-3: The probe never prints the socket path
  - Given `SSH_AUTH_SOCK` set to a known path
  - When the probe runs with a stub `claude`
  - Then the output does not contain that path

## Dependencies
- REQ-001
