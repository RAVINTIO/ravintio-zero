---
title: "Requirement: REQ-001 - Monitor expiry and re-arm"
summary: "The baseline and suite wait rules name the 10-minute Monitor expiry, the re-arm, and a wait that never expires."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Monitor expiry and re-arm

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000633-monitor-expiry-rearm
**Source:** US-001
**Priority:** must-have

## User Story

As a step session, I want the suite rules to name the Monitor expiry and a wait that never expires. A long suite then costs no extra turns.

## Functional Requirements
- Rule `p0-start-baseline` gets one more sub-bullet. It names the preferred wait form. The step runs the suite as the background command itself, with a 7200000 timeout, and waits for the exit notification.
- The same sub-bullet says a Monitor expires after 10 minutes with no event, also in persistent mode. It tells the step to re-arm the Monitor on the same end marker until the suite ends.
- The sub-bullet says to run the suite as the background command itself. A subshell that the shell sends to the background makes the command exit at once.
- Rule `orc-p3-fast-suite-wait` gets the same content in one sub-bullet.
- Both trees hold the same text, and no existing line of either rule changes.

## Acceptance Criteria
- [ ] AC-1: Baseline rule names the expiry
  - Given the P0 start actions reference in either tree
  - When a reader looks up rule `p0-start-baseline`
  - Then it names the 10-minute Monitor expiry, the re-arm, and the background command wait
- [ ] AC-2: Validate rule names the expiry
  - Given the validate skill in either tree
  - When a reader looks up rule `orc-p3-fast-suite-wait`
  - Then it names the same three things
- [ ] AC-3: Existing text kept
  - Given both rules
  - When a reader looks for the base wait text
  - Then each still holds "end marker", "process id", and "pgrep -f", and the baseline rule keeps "7200000"

## Dependencies
- None
