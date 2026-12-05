---
title: "Requirement: REQ-001 - hook block rule"
summary: "The skills and the hook standard state what a step does after a hook block."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - hook block rule

**Feature:** 0000736-never-reword-past-a-guard
**Source:** US-001
**Priority:** must-have

## User Story

As the human on the loop, I read one rule in the pack, so that a step never evades a guard.

## Functional Requirements

- The orchestrator reference `orchestrator-exception-stops.md` holds the rule under the anchor `stops-hook-block`.
- The same reference holds a stop message for a block with no sanctioned route.
- The orchestrator `SKILL.md` Pack Index row for that reference names a hook block.
- The implement skill holds the rule under the anchor `implement-hook-block`.
- `hook-enforcement.md` holds the rule under the anchor `ob-hook-after-block`.
- `hook-enforcement.md` names the Write tool route under the anchor `ob-hook-write-route`.
- The route covers file content only, and never runs the blocked action.
- `docs/how-zero-works.md` lists the step a blocked run takes.

## Acceptance Criteria

- [ ] AC-1: both skills hold the rule
  - Given the orchestrator text and the implement skill
  - When a suite reads the two rule anchors
  - Then each says never reword, split, encode, or reorder a command to get past a hook block
  - And each names `hook-enforcement.md`, a sanctioned route, and `Blocked:`
- [ ] AC-2: the hook standard holds the rule and the route
  - Given `hook-enforcement.md`
  - When a suite reads its two new rule anchors
  - Then one holds the rule
  - And one names the Write tool for a guard that matches words inside file content
- [ ] AC-3: the size caps hold
  - Given the edited skill files
  - When the size suites run
  - Then the orchestrator `SKILL.md` is 9000 bytes or fewer
  - And all skill files hold 1720 lines or fewer

## Dependencies

- None.
