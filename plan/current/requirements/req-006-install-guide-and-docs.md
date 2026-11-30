---
title: "Requirement: REQ-006 - Install guide and docs"
summary: "The Langfuse install guide, its link, and the standards update."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-006 - Install guide and docs

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000643-langfuse-skill-evaluation
**Source:** US-004
**Priority:** must-have

## User Story

As a maintainer, I follow one guide, so that Langfuse runs on my own machine with Docker Compose.

## Functional Requirements
- `docs/langfuse-local-install.md` holds the draft from the queue item. It holds no history and no change record.
- The guide names the variables that the installed `langfuse` package reads. The package at 3.39.2 reads `LANGFUSE_PUBLIC_KEY`, `LANGFUSE_SECRET_KEY`, and `LANGFUSE_BASEURL`. The guide sets `LANGFUSE_BASEURL`.
- `docs/architecture-overview.md` links the guide where it names the evaluation runner.
- `ravintio-zero/standards/skill-evaluation-standards.md` documents `--skill`, `--model`, `--ref`, `--langfuse`, `eval-compare.mjs`, `results.json`, the rubric items, and the three variables. Both trees hold the file.
- The architecture overview describes the reporter and the comparison command.
- ADR-0375 records the reporter decision.
- The build report notes that `docs/langfuse-local-install.md` needs a how-to manifest from step 31.

## Acceptance Criteria
- [ ] AC-1: the guide names the right variable
  - Given the guide
  - When a test reads it
  - Then it holds `LANGFUSE_BASEURL` and no `LANGFUSE_HOST`
- [ ] AC-2: the overview links the guide
  - Given `docs/architecture-overview.md`
  - When a test reads it
  - Then it links `langfuse-local-install.md`
- [ ] AC-3: the standard documents the new options
  - Given the standard in both trees
  - When a test reads it
  - Then it holds `--langfuse`, `--skill`, `--model`, `--ref`, `eval-compare.mjs`, and `results.json`

## Dependencies
- REQ-002 and REQ-003 for the options that the docs describe.
