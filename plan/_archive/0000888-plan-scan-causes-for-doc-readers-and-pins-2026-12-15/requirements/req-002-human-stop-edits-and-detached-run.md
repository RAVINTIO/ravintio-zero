---
title: "Requirement: REQ-002 - Human stop edits and detached run"
summary: "A plan rule lists the edits for each answer to a human stop. The P3 test step names a detached run."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Human stop edits and detached run

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000888-plan-scan-causes-for-doc-readers-and-pins
**Source:** US-003 and US-004 (backlog 0000856)
**Priority:** must-have

## User Story

As a plan author, I list the edits for each answer to a planned human stop. As a P3 runner, I run a long full suite detached. Approval then causes no rework, and the time limit stops no run.

## Functional Requirements
- `plan-human-stop-edits` in `plan-rules.md` says a plan with a planned human stop lists the edits that follow each possible answer. It gives each edit to a unit.
- The Pack Index row for `plan-rules.md` names a planned human stop as a trigger. The plan `SKILL.md` adds no line.
- `piv-p3-test-step` says a full suite run that can pass the task time limit runs detached, with a background `timeout` of 7200000.

## Acceptance Criteria
- [ ] AC-1: Human stop rule
  - Given the plan rules file and the plan `SKILL.md` in both trees
  - When `rule_text plan-human-stop-edits` runs and the agent reads the Pack Index row
  - Then the text holds `planned human stop`, `each possible answer`, and `unit`, and the row holds `human stop`
- [ ] AC-2: Detached run
  - Given the P3 skill in both trees
  - When `rule_text piv-p3-test-step` runs
  - Then the text holds `baseline-command.mjs`, `repo's own test`, `time limit`, `detached`, and `7200000`
- [ ] AC-3: Size holds
  - Given the edited skills
  - When `wc -l` runs on the plan `SKILL.md` and `test-0000877-req-004-plan-free-lines.sh` runs
  - Then the plan `SKILL.md` holds 213 lines or fewer and the suite passes

## Dependencies
- REQ-001 and REQ-003 edit files in the same skill.
