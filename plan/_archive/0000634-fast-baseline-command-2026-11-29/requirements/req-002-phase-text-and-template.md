---
title: "Requirement: REQ-002 - Phase text and template"
summary: "P0, P2, and P3 text and the product template use the baseline command script."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Phase text and template

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000634-fast-baseline-command
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I name the baseline command in `product.yml`, so that a step's baseline and full suite end in under 5 minutes.

## Functional Requirements
- The P0 baseline step runs the command that the script prints, in a clean clone.
- The P2 full suite rule and the P3 test step run the same command.
- If the script exits 1, P0 logs it in the build log and runs the pack suite.
- `product.template.yml` documents the optional `baselineCommand` key.
- `testing-standards.md` section 9 names the key.

## Acceptance Criteria
- [ ] AC-1: Phase text names the script
  - Given the P0 start actions, the implement skill, and the validate skill
  - When a suite reads the rule text
  - Then each of the three names `baseline-command.mjs`
- [ ] AC-2: Fallback text
  - Given the P0 baseline rule
  - When a suite reads it
  - Then it names the exit 1 fallback to the pack suite
- [ ] AC-3: Template and standard
  - Given `product.template.yml` and `testing-standards.md`
  - When a suite reads them
  - Then both name `baselineCommand`

## Dependencies
- REQ-001
