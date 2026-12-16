---
title: "Risk Register - 0000902-powershell-suites-and-ci-duration"
summary: "Risks of the weighted shard split."
status: "active"
version: "0.1.0"
---
# Risk Register - 0000902-powershell-suites-and-ci-duration

**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A wrong split skips a suite | low | high | A test asserts one run for each suite | open |
| R-002 | operational | Runner time varies past 420 seconds | medium | low | Compare several runs | accepted |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Suite times stay stable between runs | Shards grow uneven | open |
