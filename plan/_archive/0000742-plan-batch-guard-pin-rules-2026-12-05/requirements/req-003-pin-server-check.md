---
title: "Requirement: REQ-003 - pin check against the target server"
summary: "A new pin records the latest release and the server it supports."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - pin check against the target server

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000742-plan-batch-guard-pin-rules
**Source:** US-003
**Priority:** must-have

## User Story

As a pack maintainer, I want each new pin compared with its target server, so that no live run rejects it.

## Functional Requirements

- `plan-rules.md` asks for a `Pin:` build log line for each new or changed dependency.
- The plan compares the supported server version with the server the project installs.
- A pin below the latest release states its reason and still follows `_version-policy.md`.

## Acceptance Criteria

- [ ] AC-1: the plan records the pin
  - Given the plan rules
  - When a run adds or changes a dependency
  - Then the `Pin:` line holds the pin, the latest release, the supported server version, and the installed server version
- [ ] AC-2: the plan compares the server
  - Given the plan rules
  - When the pin does not support the installed server
  - Then the rules tell the plan to change the pin or the server before P2
- [ ] AC-3: a lower pin states its reason
  - Given the plan rules
  - When a pin is below the latest release
  - Then the `Pin:` line states the reason
  - And the reason never overrides the bar on an older major in `_version-policy.md`

## Dependencies

- none
