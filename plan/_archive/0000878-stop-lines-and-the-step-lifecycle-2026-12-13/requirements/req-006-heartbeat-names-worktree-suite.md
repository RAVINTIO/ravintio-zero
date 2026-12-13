---
title: "Requirement: REQ-006 - The heartbeat names a worktree suite"
summary: "The heartbeat names a suite that runs in the step worktree as well as one in a clean clone."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-006 - The heartbeat names a worktree suite

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000878-stop-lines-and-the-step-lifecycle
**Source:** US-006
**Priority:** should-have

## User Story

As the coordinator, I want the heartbeat to name a suite that runs in the step worktree, so that I see it run. (0000869)

## Functional Requirements
- `suiteRunning` in `initiative-watch.mjs` also matches a process whose command line names `run-tests.sh` or a `test-*.sh` suite and whose working folder lies in the step worktree.
- The working folder comes from `lsof -a -d cwd -p {pid} -Fn` for each matching process. `RAVINTIO_WATCH_LSOF` names another executable for tests.
- A clean-clone match still wins. The part reads `suite running {name}, {age}`, where the age counts from the process start time.

## Acceptance Criteria
- [ ] AC-1: The heartbeat names a worktree suite
  - Given a process list with `bash ravintio-zero/tests/run-tests.sh` and a stub `lsof` that reports the step worktree as its folder
  - When the watcher prints a heartbeat
  - Then the heartbeat holds `suite running full suite`
- [ ] AC-2: The heartbeat skips a suite in another folder
  - Given the same process list and a stub `lsof` that reports another folder
  - When the watcher prints a heartbeat
  - Then the heartbeat holds no `suite running` part
- [ ] AC-3: The heartbeat still names a clean-clone suite
  - Given a process under `.t/ravintio-clean-clone-*`
  - When the watcher prints a heartbeat
  - Then the heartbeat names it as before

## Dependencies
- REQ-005 shares `initiative-watch.mjs`.
