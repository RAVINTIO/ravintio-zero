---
title: "Requirement: REQ-002 - Each manifest has a trigger or a stated reason"
summary: "The registry manifest triggers on component.yml, and a manifest with no trigger states why."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Each manifest has a trigger or a stated reason

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000842-docs-current-guards-cover-writes
**Source:** US-002
**Priority:** must-have

## User Story

As a maintainer, I get a registry trigger and a reason for each doc with no trigger. Then `docs-check.mjs ship` names each doc that a change leaves stale. (0000834)

## Functional Requirements
- The manifest schema and the parser accept an optional `no_trigger_reason` string.
- `docs-check.mjs check` fails a manifest with an empty `update_when` and no `no_trigger_reason`.
- A manifest with a non-empty `update_when` and a `no_trigger_reason` also fails, because the two contradict.
- `docs/manifest/component-registry.md.yml` triggers on `src/*/component.yml`.
- `docs/manifest/about.md.yml` and `docs/manifest/adr.yml` state why they have no trigger.

## Acceptance Criteria
- [ ] AC-1: An empty trigger list with no reason fails
  - Given a fixture manifest with `update_when: []` and no `no_trigger_reason`
  - When `docs-check.mjs check` runs
  - Then it exits 1 and names the manifest
- [ ] AC-2: A changed component.yml names the registry
  - Given a fixture branch that changes `src/demo/component.yml`
  - When `docs-check.mjs ship --base` runs
  - Then it lists `docs/component-registry.md` as `NOT updated`
- [ ] AC-3: A stated reason passes
  - Given a fixture manifest with `update_when: []` and a `no_trigger_reason`
  - When `docs-check.mjs check` runs
  - Then it exits 0

## Dependencies
- REQ-003 uses the same parser change.
