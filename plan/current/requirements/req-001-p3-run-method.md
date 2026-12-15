---
title: "Requirement: REQ-001 - P3 run method"
summary: "A plan rule names the P3 run method for a criterion that needs a driving script."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - P3 run method

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000890-plan-rules-for-guards-and-p3-runs
**Source:** US-001 (backlog 0000796)
**Priority:** must-have

## User Story

As a plan author, I name the P3 run method for a criterion that needs a driving script. The script then lands as a suite case under the Component Paths.

## Functional Requirements
- `plan-p3-run-method` says that if an acceptance criterion needs a script to drive the software in P3, the plan names the P3 run method for it.
- The rule makes the driving script a suite case under the Component Paths. A scratch script in a temp folder fails, because `gate-write` blocks it.
- The rule never asks to loosen `gate-write`.
- The rule sits in `references/plan-rules.md` under the heading `P3 runs`.

## Acceptance Criteria
- [ ] AC-1: Run method rule
  - Given the reference file in both trees
  - When `rule_text plan-p3-run-method` runs
  - Then the text holds `driving script`, `P3 run method`, `suite case`, and `Component Paths`
- [ ] AC-2: The rule keeps the guard strict
  - Given the same rule text
  - When the suite reads it
  - Then the text holds `gate-write` and `scratch script`
- [ ] AC-3: Existing pins hold
  - Given the edited reference file
  - When `test-0000742-req-001-003-plan-rules.sh` and `test-0000889-req-001-003-plan-input-and-permission-rules.sh` run
  - Then every assertion passes

## Dependencies
- REQ-002, REQ-003, and REQ-005 edit the same file.
