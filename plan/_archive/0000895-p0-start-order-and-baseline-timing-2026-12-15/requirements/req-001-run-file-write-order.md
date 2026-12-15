---
title: "Requirement: REQ-001 - Run file write order"
summary: "P0 start actions tell the agent to write the sentinel and each run file in its own Write call."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Run file write order

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000895-p0-start-order-and-baseline-timing
**Source:** US-001 (0000714)
**Priority:** must-have

## User Story

As the agent, I write the sentinel and each run file in its own Write call, so that `gate-write` blocks no command.

## Functional Requirements

- The `p0-start-sentinel` rule says `plan/.feature-id`, `plan/.run-mode`, and `plan/.run-speed` each need a call of their own, before any file under `plan/current/`.
- The rule names the Write tool for these files and says a compound shell command fails as a whole.
- The rule keeps its existing text, including "Write the sentinel" and "Include in the discovery commit."

## Acceptance Criteria

- [ ] AC-1: Run files named
  - Given the P0 start actions reference
  - When a reader opens rule `p0-start-sentinel`
  - Then the rule names `plan/.feature-id`, `plan/.run-mode`, and `plan/.run-speed`
- [ ] AC-2: Write tool named
  - Given the same rule
  - When a reader looks for the way to write the files
  - Then the rule names the Write tool and says a compound command fails as a whole
- [ ] AC-3: Base text kept
  - Given the existing pins on the rule
  - When the suites for features 0000631 and 0000632 run
  - Then they pass

## Dependencies

- None.
