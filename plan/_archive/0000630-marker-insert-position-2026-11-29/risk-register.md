---
title: "Risk Register - Marker script inserts inside the phase block"
summary: "Technical risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Marker script inserts inside the phase block

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000630-marker-insert-position
**Version:** 0.168.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A phase block in a log already holds a marker below the divider, so old and new lines sit in different places | low | low | `build-log-check.mjs` reads markers by unit name, so position does not matter to it | accepted |
| R-002 | technical | A test pins the old insert position | low | low | The test search found no pin. If a pin appears, update it and log a `Pin update:` line | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A `---` line sits directly before `## Summary`, with blank lines allowed between | The line lands above `## Summary` as it does now | open |
