---
title: "Requirement: REQ-001 - Seven-digit ADR collisions"
summary: "id-collisions.mjs finds and renumbers ADRs with four to seven digits and keeps the width."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Seven-digit ADR collisions

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000623-seven-digit-adr-collisions
**Source:** US-001
**Priority:** must-have

## User Story

As the coordinator, I want the collision module to renumber seven-digit ADRs, so that I do not rename files by hand.

## Functional Requirements
- The ADR file pattern accepts four to seven digits: `^docs/adr/(\d{4,7})-([^/]+)\.md$`.
- The module gives a colliding PR file the next free id. That id is above the highest ADR number in the tree and the counter.
- The new id keeps the width of the old id. A seven-digit id gets a seven-digit id.
- The module fixes the file name, the heading, the title, and the PR's lines that cite the old id. The title keeps its form, with or without leading zeros.
- The module writes the counter with the wider of the counter's own width and the new id's width. With no counter file, it writes one at the new id's width.
- Four-digit behaviour stays the same.
- `roadmap-standards.md` and `docs/architecture-overview.md` state that the module accepts four to seven digits. Both pack trees hold the same text.

## Acceptance Criteria
- [ ] AC-1: Seven-digit collision
  - Given two branches that each add a seven-digit ADR with the same number
  - When the module runs on the merge
  - Then it renames the PR file to the next free seven-digit id and fixes its heading, title, and links
- [ ] AC-2: Width kept
  - Given a repo with no `docs/adr/.next-id` and a colliding ADR of seven digits
  - When the module runs
  - Then the new id has seven digits and the counter file holds a seven-digit number
- [ ] AC-3: Four digits unchanged
  - Given the existing four-digit collision worlds
  - When the module runs
  - Then every existing result stays the same

## Dependencies
- None
