---
title: "Requirement: REQ-007 - I-E Delivery runs the docs check"
summary: "The roadmap standards and the initiative skill make I-E Delivery run both docs checks on the reshaped branch, and a breach stops delivery."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-007 - I-E Delivery runs the docs check

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000842-docs-current-guards-cover-writes
**Source:** US-004
**Priority:** must-have

## User Story

As a coordinator, I get the docs check at I-E Delivery, so that a doc left stale by the reshape stops the initiative PR. (0000833)

## Functional Requirements
- The roadmap standards state that I-E Delivery runs `node ravintio-zero/scripts/docs-check.mjs check` and `docs-check.mjs ship --base origin/main` on the reshaped branch before the PR.
- A breach (exit 1) stops delivery with a `Blocked:` line. The coordinator updates each doc that the check lists and reruns.
- The initiative skill names the same check in its I-E Delivery steps.
- Each statement carries a rule anchor.

## Acceptance Criteria
- [ ] AC-1: The standards name the check
  - Given `roadmap-standards.md`
  - When a suite reads the I-E Delivery section
  - Then it names both docs check commands and the stop on a breach
- [ ] AC-2: The initiative skill names the check
  - Given the initiative skill
  - When a suite reads its delivery steps
  - Then it names both commands before the PR step
- [ ] AC-3: A repo with no manifests skips the check
  - Given the standards text
  - When a suite reads the condition
  - Then it states that delivery runs the check only if `docs/manifest/` exists

## Dependencies
- None.
