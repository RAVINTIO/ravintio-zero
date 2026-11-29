---
title: "Risk Register - P0 writes design.md first with root paths"
summary: "Technical risks and assumptions for the start action text change."
status: "active"
version: "0.1.0"
---
# Risk Register - P0 writes design.md first with root paths

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000632-design-first-root-paths
**Version:** 0.159.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A frozen-line or size-cap test fails when the reference grows. | medium | low | The step adds a sub-bullet and keeps every base line. The unit runs the suites that the scan lists. | open |
| R-002 | technical | The `src/ravintio-zero/` and `ravintio-zero/` trees drift. | low | medium | Each unit edits both trees. `test-0000493-req-004` and a final diff catch drift. | open |
| R-003 | technical | The new text breaks the prose check. | low | low | The unit runs the prose check on each edited file. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The `gate-write` hook keeps blocking a write outside `plan/` and `docs/` while no design exists. | The sub-bullet describes a block that no longer happens. | open |
