---
title: "Risk Register - ID collisions accept seven-digit ADR ids"
summary: "Technical risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - ID collisions accept seven-digit ADR ids

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000623-seven-digit-adr-collisions
**Version:** 0.167.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A mixed-width tree gives a wrong "next free" number. | low | low | The module takes the highest number in the tree as a number, so width does not change the order. A test covers a mixed tree. | open |
| R-002 | technical | The title rewrite misses a padded title. | medium | low | The pattern accepts leading zeros and keeps the title's own form. A test covers a padded title. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A consumer's `docs/adr/.next-id` has the width of its ADR ids, or is absent. | The counter takes the wider width, and a reviewer sees it in the diff. | open |
