---
title: "Risk Register - 0000900-doc-trigger-guards"
summary: "Risks of the three guard changes."
status: "active"
version: "0.1.0"
---
# Risk Register - 0000900-doc-trigger-guards

**Feature:** 0000900-doc-trigger-guards
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|------------|--------|
| R-001 | operational | A correct Ready line that names a second PR gets a block | low | low | The block reason tells the step to name only its own PR | open |
| R-002 | technical | A new, uncommitted manifest adds no trigger at `ship` | low | low | CI reads the committed tree, and `check` still reads new manifests | accepted |
| R-003 | security | A claim that writes the PR number in words passes the compare | low | low | The driver reads the number from the ready file, not the reply | accepted |
