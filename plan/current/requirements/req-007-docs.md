---
title: "Requirement: REQ-007 - Docs describe the console and its limits"
summary: "Docs describe the console and its limits."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-007 - Docs describe the console and its limits

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000641-local-web-console
**Source:** US-001
**Priority:** should-have

## User Story

As a human on the loop, I read how to start the console and what it never does, so that I use it safely.

## Functional Requirements
- `roadmap-standards.md` holds a console section with rule anchors for the start command, the token, the controls, and the excluded controls.
- `component.yml` and `docs/architecture-overview.md` name the console. ADR 0372 records the design.
- The pack docs say setup never installs or starts the console.

## Acceptance Criteria
- [ ] AC-1: roadmap rules
  - Given the standards file in both trees
  - When the test greps the console rule anchors
  - Then each anchor exists once in both trees
- [ ] AC-2: living docs
  - Given the updated `component.yml` and architecture overview
  - When the test greps for `console.mjs`
  - Then both files name it
- [ ] AC-3: ADR
  - Given ADR 0372
  - When the test reads its frontmatter
  - Then the status is `proposed` and the feature is `0000641-local-web-console`

## Dependencies
- Depends on REQ-001 to REQ-006.
