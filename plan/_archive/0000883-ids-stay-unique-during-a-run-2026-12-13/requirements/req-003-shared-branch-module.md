---
title: "Requirement: REQ-003 - The two id scripts share one branch read"
summary: "One module holds the branch pattern, the counter pattern, the branch line read, and the git guards."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - The two id scripts share one branch read

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000883-ids-stay-unique-during-a-run
**Source:** US-003
**Priority:** must-have

## User Story

As a pack maintainer, I read the initiative branch and counter in one module, so that the status warning and the reservation never disagree. (0000775)

## Functional Requirements
- A new module `initiative-branch.mjs` exports four values. They are the initiative branch pattern, the counter value pattern, the git guard flags, and the list of git repo variables to drop.
- The module also exports a reader for the `**Branch:**` line.
- The module runs nothing when a script imports it.
- `reserve-id.mjs` and `backlog-uncommitted.mjs` import these values and define none of them. Each keeps its own timeout and extra guards.
- Behaviour stays as it is.

## Acceptance Criteria
- [ ] AC-1: Both scripts import the module
  - Given the two scripts
  - When a test reads their source
  - Then neither defines the branch pattern, the counter pattern, or the repo variable list, and both import the module
- [ ] AC-2: Importing the module runs nothing
  - Given the module file
  - When a test imports it in a fresh process
  - Then the process prints nothing and exits 0
- [ ] AC-3: The reader accepts one form
  - Given a chart with a valid branch line, one with a bad branch, and one with none
  - When the reader runs on each
  - Then it returns the branch, null, and null

## Dependencies
- None.
