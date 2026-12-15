---
title: "Requirement: REQ-001 - State reset and input sample"
summary: "Two plan rules name what resets script state and ask for a real sample of a host-written input."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - State reset and input sample

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000889-plan-rules-for-inputs-and-permissions
**Source:** US-001 and US-004 (backlog 0000755 and 0000782)
**Priority:** must-have

## User Story

As a plan author, I name what resets script state. I also hold a real sample of another program's file. A later run then inherits no state, and a parser test reads real output.

## Functional Requirements
- `plan-state-reset` says a requirement that adds state to a long-running script names what resets that state. It gets one acceptance criterion that runs across the reset.
- `plan-input-sample` says a unit that parses a file or stream that another program writes holds a sample captured from a real run. One test reads that sample.
- Both rules sit in `references/plan-rules.md` under the heading `State and inputs`.

## Acceptance Criteria
- [ ] AC-1: State reset rule
  - Given the reference file in both trees
  - When `rule_text plan-state-reset` runs
  - Then the text holds `adds state`, `long-running script`, `names what resets`, and `across that reset`
- [ ] AC-2: Input sample rule
  - Given the reference file in both trees
  - When `rule_text plan-input-sample` runs
  - Then the text holds `another program writes`, `captured from a real run`, and `One test reads`
- [ ] AC-3: Existing pins hold
  - Given the edited reference file
  - When `test-0000742-req-001-003-plan-rules.sh` and `test-0000877-req-004-plan-free-lines.sh` run
  - Then every assertion passes

## Dependencies
- REQ-002 and REQ-003 edit the same file.
