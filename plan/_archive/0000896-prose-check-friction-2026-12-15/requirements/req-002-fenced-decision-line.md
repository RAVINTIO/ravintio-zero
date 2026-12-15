---
title: "Requirement: REQ-002 - Fenced decision line"
summary: "P0 start actions name the fenced Decision applied line for a long fork."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Fenced decision line

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000896-prose-check-friction
**Source:** US-002 (0000695)
**Priority:** should-have

## User Story

As the agent, I log a long chart fork on a fenced line. Check 9 still reads it and the prose check skips it.

## Functional Requirements

- The P0 start actions reference says a fork of 25 words or more goes on a `Decision applied (initiative chart):` line inside a text fence.
- Check 9 of `build-log-check.mjs` and the prose check stay unchanged.

## Acceptance Criteria

- [ ] AC-1: Fence named
  - Given the P0 start actions reference
  - When a suite reads rule `p0-start-decisions`
  - Then it names the fenced line for a fork of 25 words or more
- [ ] AC-2: Check 9 reads the fenced line
  - Given a build log with a fenced line that holds a 27-word fork
  - When `build-log-check.mjs` runs on it
  - Then check 9 finds the line
- [ ] AC-3: Prose check skips the fence
  - Given the same build log
  - When `prose-check.mjs check --files` runs on it
  - Then it exits 0

## Dependencies

- None.
