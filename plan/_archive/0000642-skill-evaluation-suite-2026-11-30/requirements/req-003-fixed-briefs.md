---
title: "Requirement: REQ-003 - Fixed briefs"
summary: "Three fixed brief files give each skill change the same input."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Fixed briefs

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000642-skill-evaluation-suite
**Source:** US-003
**Priority:** must-have

## User Story

As a maintainer, I compare scores before and after a skill change, so that I see whether the change helped.

## Functional Requirements
- `ravintio-zero/scripts/eval-briefs/` holds at least 3 brief files, named `01-*.md`, `02-*.md`, and `03-*.md`.
- Each brief states a problem, one user story, and at least 2 acceptance criteria. Each is small enough for one pipeline run.
- Each brief asks for a change that needs no network and no new dependency.

## Acceptance Criteria
- [ ] AC-1: Three briefs exist
  - Given the briefs folder
  - When the test lists its `*.md` files
  - Then it finds at least 3
- [ ] AC-2: Each brief has the required parts
  - Given each brief file
  - When the test searches for the headings `## Problem`, `## User story`, and `## Acceptance criteria`
  - Then each heading is present in each file

## Dependencies
- none
