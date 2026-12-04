---
title: "Risk Register - How Zero works process reference"
summary: "Risks of a governed process reference."
status: "active"
version: "0.1.0"
---
# Risk Register - How Zero works process reference

**Feature:** 0000646-how-zero-works
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | operational | A change to a covered skill file that leaves the flow alone still forces a doc edit | medium | low | The manifest names only the sources that entry 0000647 lists | accepted |
| R-002 | technical | The doc states a step that the sources do not support | medium | medium | A review agent checks each step against the sources before P3 | mitigated |
| R-003 | operational | Later flow steps exceed the list limit | low | low | Raise the limit and keep one sentence per step, per the chart decision | accepted |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Globs over whole skill folders match the wording of entry 0000647 | A reference file change triggers more updates than the human wants | open |
