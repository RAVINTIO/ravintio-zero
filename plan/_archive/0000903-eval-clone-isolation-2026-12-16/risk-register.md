---
title: "Risk Register - Eval clone isolation"
summary: "Risks of the eval clone change."
status: "active"
version: "0.1.0"
---
# Risk Register - Eval clone isolation

**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | operational | A model login needs a variable outside the list. | low | low | `--pass-env` adds it. | open |
| R-002 | security | A process that starts a new session leaves the group. | low | medium | The sandbox limits its writes. The standard names the limit. | accepted |
| R-003 | technical | An installed hook stops a brief. | low | medium | The score shows the real pipeline. | accepted |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | `HOME` and the listed variables carry the model login. | A brief fails until the maintainer adds the variable. | open |
