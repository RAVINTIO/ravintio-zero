---
title: "Requirement: REQ-010 - Resolver keeps both sides of a doc section"
summary: "A new resolver keeps the lines of both sides in a doc section and stops on a same-line edit."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-010 - Resolver keeps both sides of a doc section

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000840-driver-watcher-report-stops
**Source:** US-007
**Priority:** must-have

## User Story

As a coordinator, I resolve a doc that two steps both extended, so that a shared doc does not stop a step. (0000823)

## Functional Requirements
- A new module `shared-doc-resolver.mjs` resolves a conflict hunk of a listed doc when each side only adds lines to the base. It keeps the base lines, then the lines that the PR side added, then the lines that the base side added.
- It stops with an error that names the file and the line. That happens when both sides change the same base line or one side removes a base line.
- It accepts the forms above and stops on every other hunk form.

## Acceptance Criteria
- [ ] AC-1: Both sides added lines
  - Given two fixture branches that add different lines to one doc section
  - When the resolver merges them
  - Then the result holds both sets of lines and no marker
- [ ] AC-2: Same-line edit stops
  - Given two fixture branches that edit the same base line
  - When the resolver merges them
  - Then it throws an error that names the file and the merge stays unresolved
- [ ] AC-3: A removed line stops
  - Given one side that deletes a base line
  - When the resolver merges the branches
  - Then it throws and changes no file

## Dependencies
- REQ-013 holds the file list that gates the resolver.
