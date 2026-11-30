---
title: "Risk Register - Skill evaluation suite"
summary: "Technical and operational risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Skill evaluation suite

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000642-skill-evaluation-suite
**Version:** 0.183.0
**Overall Risk Level:** medium

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | operational | A run spends paid model calls the maintainer did not expect | medium | medium | The runner needs `--yes`, prints the brief count first, and refuses in CI | open |
| R-002 | technical | The `claude` command asks for permissions and the run stalls | medium | low | `--claude-args` lets the maintainer set the permission mode, and a timeout fails the brief | open |
| R-003 | technical | The two pack trees drift apart | low | medium | One unit edits both trees, and `sync-installed.mjs --check` runs in the suite | open |
| R-004 | security | A run in the clone changes the real repo | low | high | The runner clones with `git clone` and runs only inside the clone | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A stub script can stand in for `claude` in tests | The tests need another seam | open |
| A-002 | `workflow-metrics.mjs` prints a `Breaches: N` line | The score reads 0 breaches and the test fails | open |
