---
title: "Requirement: REQ-004 - No key in files or logs"
summary: "No Langfuse key reaches a tracked file, an output file, or a log."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - No key in files or logs

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000643-langfuse-skill-evaluation
**Source:** US-003
**Priority:** must-have

## User Story

As a maintainer, I keep every Langfuse key in my environment, so that no key reaches a tracked file, a log, or agent context.

## Functional Requirements
- The reporter and the runner read the keys from the environment only. They accept no key as an argument.
- The runner never prints, logs, or writes a key value. This covers the table, the error lines, `results.json`, and `claude-output.txt`.
- The reporter replaces each key value, and the Basic authorisation value built from the keys, with `[redacted]` before it prints a message.
- No tracked file holds a string that matches a Langfuse key. A key starts with `pk-lf-` or `sk-lf-` and continues with eight or more hex digits or hyphens.
- The install guide shows keys as `pk-lf-...` and `sk-lf-...` only.

## Acceptance Criteria
- [ ] AC-1: no key in runner output or files
  - Given distinctive key values in the environment and a stub client
  - When the runner runs with `--langfuse`
  - Then neither value appears in stdout, stderr, `results.json`, or `claude-output.txt`
- [ ] AC-2: a failing client leaks no key
  - Given a client whose upload error message holds both key values
  - When the runner reports to Langfuse
  - Then the printed line holds `[redacted]` and neither value
  - And the exit code is 1
- [ ] AC-3: no key in tracked files
  - Given the tracked files of the repo
  - When a test greps them for the key pattern
  - Then it finds no match

## Dependencies
- REQ-001 and REQ-002.
