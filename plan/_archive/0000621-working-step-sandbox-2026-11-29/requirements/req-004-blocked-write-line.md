---
title: "Requirement: REQ-004 - A blocked write stops the step"
summary: "A sandboxed step session stops with a Blocked line that names the path when a write fails."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - A blocked write stops the step

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000621-working-step-sandbox
**Source:** US-004
**Priority:** must-have

## User Story

As a maintainer, I see a sandboxed step stop with `Blocked:` and the path, so that no step runs on with an empty path.

## Functional Requirements
- When the sandbox is on, the driver appends one sentence to the step start prompt and to the continue prompt.
- The sentence tells the session to stop with a `Blocked:` line that names the path if a write outside the allowed paths fails.
- The sentence also tells the session to never carry on with an empty path.
- When the sandbox is off, neither prompt changes.

## Acceptance Criteria
- [ ] AC-1: The start prompt holds the sentence
  - Given `RAVINTIO_STEP_SANDBOX=1`
  - When the driver starts a step
  - Then the prompt argument holds the `Blocked:` sentence
- [ ] AC-2: The continue prompt holds the sentence
  - Given `RAVINTIO_STEP_SANDBOX=1` and a step that ends its turn unmerged
  - When the driver resumes the session
  - Then the continue prompt holds the `Blocked:` sentence
- [ ] AC-3: Off changes nothing
  - Given the setting is unset
  - When the driver starts a step
  - Then the prompt argument equals `Run initiative step {n}`

## Dependencies
- REQ-001, REQ-002
