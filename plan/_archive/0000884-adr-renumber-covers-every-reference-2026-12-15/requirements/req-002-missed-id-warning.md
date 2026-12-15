---
title: "Requirement: REQ-002 - Missed id warning"
summary: "The command prints one warning for each added line that still holds an old id."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Missed id warning

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000884-adr-renumber-covers-every-reference
**Source:** US-002 (backlog 0000800)
**Priority:** must-have

## User Story

As a step, I see a warning for each added line that still holds an old id, so that I fix it before the push.

## Functional Requirements
- After a renumber, the module lists each Markdown line that the PR added and that still holds the old id.
- The result array carries the list as a `warnings` property. Each item holds the file, the line number, and the old id.
- The command prints `warning: {file}:{line}: still holds {id}` for each item, after the `renumbered:` lines.
- A warning never changes the exit code.

## Acceptance Criteria
- [ ] AC-1: Warning on a missed line
  - Given a PR line `range 0301 to 0305` that the rewrite leaves unchanged
  - When the command runs
  - Then it prints `warning:` with the file, the line number, and `0301`
- [ ] AC-2: No warning on a rewritten line
  - Given a PR line `see ADR-0301`
  - When the command runs
  - Then it prints no `warning:` line for that line
- [ ] AC-3: Exit code
  - Given one warning and no other problem
  - When the command ends
  - Then the exit code is 0

## Dependencies
- REQ-001
