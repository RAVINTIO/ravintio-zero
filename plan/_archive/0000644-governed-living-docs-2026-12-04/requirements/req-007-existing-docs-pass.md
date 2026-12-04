---
title: "Requirement: REQ-007 - Existing docs pass the check"
summary: "Existing docs pass the check."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-007 - Existing docs pass the check

**Skill:** [plan](../../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000644-governed-living-docs
**Source:** US-007
**Priority:** must-have

## User Story

As a maintainer, I read living docs that all pass the check.

## Functional Requirements
- Each file under `docs/` has a manifest in this repo.
- Each living doc states only what is true now, with no `Last updated:` line.
- A doc that cannot meet the limits splits into more docs, each with its own manifest.

## Acceptance Criteria
- [ ] AC-1: Whole repo passes
  - Given this repo at the end of the step
  - When `docs-check.mjs check` runs
  - Then it exits 0 with no warning
- [ ] AC-2: No stamps
  - Given the files under `docs/` outside `docs/adr/`
  - When a test searches them
  - Then none holds `Last updated:`
- [ ] AC-3: Hooks trigger
  - Given `docs/architecture-overview.md` or its split docs
  - When a hook changes and the docs do not
  - Then `ship` exits 1

## Dependencies
- `ravintio-zero` component.
