---
title: "Requirement: REQ-001 - Own run folder"
summary: "The runner scores only a run folder that the brief created."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Own run folder

**Feature:** 0000734-eval-scores-own-run
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I get a score only from the run folder that the brief created, so that each score measures the brief.

## Functional Requirements

- The runner scores a new `plan/_archive/` folder that holds a `build-log.md`.
- With no such folder, it scores `plan/current/` only if the brief created or changed its `build-log.md`.
- A run folder counts only if it is a plain folder in the clone, with a build log that the clone did not already hold.
- In every other case, the brief scores 0 with the note `no run folder`.

## Acceptance Criteria

- [ ] AC-1: inherited plan scores nothing
  - Given a source repo with `plan/current/build-log.md` and a command that writes no run folder
  - When the runner runs the brief
  - Then the brief scores 0 with the note `no run folder`
- [ ] AC-2: new run folder scores alone
  - Given the same source repo and a command that writes a new run folder with no breach
  - When the runner runs the brief
  - Then the brief scores 100 from that folder
- [ ] AC-3: restored plan scores nothing
  - Given a command that restores the inherited `plan/current/` from git history
  - When the runner finds the run folder
  - Then the brief scores 0 with the note `no run folder`
