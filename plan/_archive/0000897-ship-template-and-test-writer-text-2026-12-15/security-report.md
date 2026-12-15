---
title: "Security Report - Ship, template, and test writer text"
summary: "Security review of the text changes."
status: "active"
version: "0.1.0"
---
# Security Report - Ship, template, and test writer text

**Feature:** 0000897-ship-template-and-test-writer-text

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | low | data-exposure | ravintio-zero | `skills/ravintio-ship/SKILL.md` tells the agent to commit every change under `plan/current/`, which could include a secret | The credential stop and the PR body scan stay in force | accepted |

No critical or high finding. The change edits no hook, guard, or script. It adds no dependency.

## Risk register

- R-001 did not occur. The ship skill stays at or under 135 lines.
- R-002 did not occur. The step recorded the process trace again.
- R-003 stays open until the closing push.
