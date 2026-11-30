---
title: "Risk Register - 0000635-commit-p3-reports"
summary: "Technical and operational risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - 0000635-commit-p3-reports

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000635-commit-p3-reports
**Version:** 0.177.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A suite pins the resume reference or the finding order, and the edit breaks it | medium | low | The test impact scan lists each suite. The agent runs them before P3. | open |
| R-002 | operational | A git failure hides the finding in a resumed session | low | low | The script prints nothing on failure, as for the step branch lines. The other checks still run. | accepted |
| R-003 | technical | The two pack trees drift | low | medium | `sync-installed.mjs --check` and the mirror diff run in the suite. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The three P3 reports are the only P3 files | The finding misses a report | open |
| A-002 | `git status --porcelain` shows an untracked report as `??` | A staged report goes unreported | open |
