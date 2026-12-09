---
title: "Requirement: REQ-011 - Resolver handles only component.yml version and list fields"
summary: "For a component.yml, the resolver handles the version and list fields only."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-011 - Resolver handles only component.yml version and list fields

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000840-driver-watcher-report-stops
**Source:** US-007
**Priority:** must-have

## User Story

As a coordinator, I resolve the version and list fields of a component.yml, so that two steps that bump it do not stop. (0000823)

## Functional Requirements
- For a `component.yml`, the resolver resolves a hunk only when it sits in the `version` field or in a block list field. The `version` field takes the higher semver. A list field keeps the items of both sides.
- It stops on a hunk in any other field.

## Acceptance Criteria
- [ ] AC-1: Versions take the higher
  - Given two branches that set `version` to `0.209.1` and `0.210.0`
  - When the resolver merges them
  - Then the file holds `0.210.0`
- [ ] AC-2: List items join
  - Given two branches that each add an item to the same list field
  - When the resolver merges them
  - Then the list holds both items once
- [ ] AC-3: Another field stops
  - Given two branches that edit `purpose.summary` differently
  - When the resolver merges them
  - Then it throws and names the field

## Dependencies
- REQ-010 sets the hunk reader.
