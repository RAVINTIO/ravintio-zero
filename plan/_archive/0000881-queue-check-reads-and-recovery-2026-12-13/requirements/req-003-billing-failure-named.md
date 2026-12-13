---
title: "Requirement: REQ-003 - Billing failure named"
summary: "The queue, the activate script, and the step name a GitHub Actions billing failure and quote the GitHub message."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Billing failure named

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000881-queue-check-reads-and-recovery
**Source:** US-003
**Priority:** should-have

## User Story

As the human, I read a stop line that names a billing failure and quotes the GitHub message, so that I know the cause.

## Functional Requirements
- A new `billing-failure.mjs` exports `findBillingFailure(text)`. It returns the matching sentence or an empty string.
- The match covers "recent account payments have failed" and "spending limit needs to be increased", ignoring case.
- The queue reads the annotations of a failed check run and the activate script reads those of a failed check. Each appends `GitHub Actions billing failure: "{message}"` to its stop line.
- The helper cuts the quote to 300 characters and strips control characters.
- The roadmap standards tell a step to name a billing failure in its `Blocked:` line.

## Acceptance Criteria
- [ ] AC-1: Queue names the failure
  - Given a fake `gh` that reports a failed check whose annotation holds the billing message
  - When the queue stops on the failed check
  - Then the stop line holds `GitHub Actions billing failure` and the quoted message
- [ ] AC-2: Activate names the failure
  - Given a fake `gh` that fails the checks of the activation PR with the billing message
  - When the activate script blocks
  - Then its `Blocked:` line names the billing failure
- [ ] AC-3: Other failures stay as they are
  - Given a failed check with no billing text
  - When the queue or the script stops
  - Then the stop line has no billing text

## Dependencies
- REQ-001 and REQ-002 edit the same file, so this unit runs after them.
