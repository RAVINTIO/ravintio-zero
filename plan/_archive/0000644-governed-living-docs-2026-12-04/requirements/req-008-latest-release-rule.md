---
title: "Requirement: REQ-008 - Latest stable release rule"
summary: "Latest stable release rule."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-008 - Latest stable release rule

**Skill:** [plan](../../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000644-governed-living-docs
**Source:** US-008
**Priority:** must-have

## User Story

As a maintainer, I get the latest stable release of each dependency a step chooses.

## Functional Requirements
- Rule 1 of `_version-policy.md` covers every dependency that a step adds or chooses, in any phase.
- The covered kinds are libraries, services, Docker images, external tools, and runbook versions.
- Code or a runbook that targets an older major moves to the latest. A step never pins the old major or uses a vendor migration bridge. A `quirks.md` compatibility constraint stays the exception.
- The plan skill confirms each new or changed dependency against its registry and logs it in the build log.

## Acceptance Criteria
- [ ] AC-1: Wider rule
  - Given the version policy
  - When a test reads rule `lib-latest-stable`
  - Then it names libraries, services, Docker images, tools, and runbooks
- [ ] AC-2: Older major
  - Given the version policy
  - When a test reads rule `lib-no-old-major`
  - Then it forbids a pin or a migration bridge and keeps the `quirks.md` exception
- [ ] AC-3: Plan check
  - Given the plan skill
  - When a test reads rule `plan-latest-version`
  - Then it requires the registry check and a build log line

## Dependencies
- `ravintio-zero` component.
