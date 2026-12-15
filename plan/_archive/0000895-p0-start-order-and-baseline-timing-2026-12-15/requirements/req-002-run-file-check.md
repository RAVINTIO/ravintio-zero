---
title: "Requirement: REQ-002 - Run file check"
summary: "build-log-check.mjs fails a Run mode or Run speed line with no run file."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Run file check

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000895-p0-start-order-and-baseline-timing
**Source:** US-002 (0000790)
**Priority:** must-have

## User Story

As the human, I see ship stop on a `Run mode:` or `Run speed:` line with no run file, so that no gap reaches the archive.

## Functional Requirements

- `build-log-check.mjs` adds check 15. It applies only when the log sits at `{root}/plan/current/build-log.md`.
- A line that starts with `Run mode:` (after an optional `- `) needs the file `{root}/plan/.run-mode`.
- A line that starts with `Run speed:` needs the file `{root}/plan/.run-speed`.
- The finding names the line and the missing file.
- A log elsewhere skips the check.

## Acceptance Criteria

- [ ] AC-1: Missing run mode file
  - Given a log at `plan/current/build-log.md` with a `Run mode:` line and no `plan/.run-mode`
  - When `build-log-check.mjs` runs
  - Then it exits 1 and the finding names `plan/.run-mode`
- [ ] AC-2: Missing run speed file
  - Given a log with a `Run speed:` line and no `plan/.run-speed`
  - When `build-log-check.mjs` runs
  - Then it exits 1 and the finding names `plan/.run-speed`
- [ ] AC-3: Both files present or log elsewhere
  - Given both run files exist, or the log sits outside `plan/current/`
  - When `build-log-check.mjs` runs
  - Then check 15 reports no finding

## Dependencies

- None.
