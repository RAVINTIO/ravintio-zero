---
title: "Risk Register - 0000738-reserve-ids-against-base"
summary: "Risks of reading the counter from origin during a reservation."
status: "active"
version: "0.1.0"
---
# Risk Register - 0000738-reserve-ids-against-base

**Feature:** 0000738-reserve-ids-against-base
**Version:** 0.190.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | operational | A slow `origin` delays a reservation | low | low | A 30 second limit on each git call, then a warning | mitigated |
| R-002 | operational | Two unmerged steps reserve one id | medium | low | The merge queue renumbers with `id-collisions.mjs` | accepted |
| R-003 | security | A crafted branch name reaches git as an option | low | medium | A strict branch pattern and argument arrays | mitigated |
| R-004 | technical | A test repo with no `origin` now prints a warning | low | low | The read runs only in an active initiative | mitigated |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A merged step raises the counter on the initiative branch | The base value stays stale | open |
