---
title: "Requirement: REQ-002 - weakening report"
summary: "Ship prints one line for each removed glob and raised limit."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - weakening report

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000750-ship-fails-weakened-manifest
**Source:** US-002
**Priority:** must-have

## User Story

As a reviewer, I get one ship line for each removed `update_when` glob and raised limit, so that I can judge each one.

## Functional Requirements

- Each line starts with `docs-check:`, names the manifest, and holds `weakened:`.
- A removed glob line quotes the glob, cut to 200 characters.
- A raised limit line names the limit, the base value, and the new value.
- These lines do not change the exit code.

## Acceptance Criteria

- [ ] AC-1: removed globs
  - Given a base manifest with two `update_when` globs
  - When the branch removes one and replaces the other with a narrower glob
  - Then ship exits 0 and prints one line for each base glob
- [ ] AC-2: raised limits
  - Given a base manifest with a `words` limit and a `list_items` limit
  - When the branch raises both, and in another run lowers both
  - Then ship prints one line for each raised limit and no line for a lowered one
- [ ] AC-3: deleted or renamed manifest
  - Given a base manifest with an `update_when` glob
  - When the branch deletes or renames the manifest
  - Then ship prints one `weakened:` line for each glob of the base manifest

## Dependencies

- REQ-001 supplies the manifest compare.

## Input Validation

- [ ] Input source: committed manifest text
- [ ] Allowed character pattern: `JSON.stringify` escapes each printed glob
- [ ] maximum length: 200 characters for a printed glob
- [ ] Failure behaviour: an invalid manifest fails ship
- [ ] Logging policy: sanitised value only in output
