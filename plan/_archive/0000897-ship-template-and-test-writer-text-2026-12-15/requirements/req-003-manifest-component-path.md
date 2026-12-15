---
title: "Requirement: REQ-003 - Manifest in Component Paths"
summary: "The design lists each component manifest that a version bump edits."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Manifest in Component Paths

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000897-ship-template-and-test-writer-text
**Source:** US-003 (0000851)
**Priority:** should-have

## User Story

As a discovery agent, I list a bumped component manifest in the design, so that `gate-write` allows the edit.

## Functional Requirements

- The design template tells P0 to list the manifest under `## Component Paths`.
- The light discovery reference says the same for a light design.

## Acceptance Criteria

- [ ] AC-1: Text
  - Given the design template and the light discovery reference
  - When a suite reads them
  - Then each names `component.yml` for Component Paths
- [ ] AC-2: Gate passes
  - Given a light design that lists `src/docs/` and `src/component.yml`
  - When `gate-write` reads an edit of `src/component.yml`
  - Then it allows the edit

## Dependencies

- None.
