---
title: "Risk Register - Ship archive writes literal git add paths"
summary: "Technical risks and assumptions for the ship skill text change."
status: "active"
version: "0.1.0"
---
# Risk Register - Ship archive writes literal git add paths

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000636-ship-literal-add-paths
**Version:** 0.172.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A frozen-line or size-cap test fails when the rule grows. | low | low | The step adds a sub-bullet and keeps every base line. The unit runs the suites that the scan lists. | open |
| R-002 | technical | The `src/ravintio-zero/` and `ravintio-zero/` trees drift. | low | medium | The unit edits both trees. `test-0000493-req-004` and a final diff catch drift. | open |
| R-003 | technical | The new text breaks the prose check. | low | low | The unit runs the prose check on the edited file. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The `block-forced-add` guard keeps blocking a variable in a `git add` segment. | The new sentence names a block that no longer exists. | open |
