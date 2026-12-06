---
title: "Risk Register - Ship fails a weakened doc manifest"
summary: "Risks of step 17."
status: "active"
version: "0.1.0"
---
# Risk Register - Ship fails a weakened doc manifest

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000750-ship-fails-weakened-manifest
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | security | A branch renames a doc to give it a new starter manifest | low | medium | Ship prints each glob of the old manifest, and the PR shows the rename | accepted |
| R-002 | operational | A true limit raise adds a line that the reviewer must read | medium | low | The line does not fail ship | accepted |
| R-003 | security | A branch weakens a key that ship does not compare, such as `sections` | low | medium | The PR diff shows the edit | accepted |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A manifest keeps its path while its doc does | A renamed doc starts again in starter mode | open |
