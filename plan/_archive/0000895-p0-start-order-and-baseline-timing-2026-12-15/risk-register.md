---
title: "Risk Register - P0 start order and baseline timing"
summary: "Technical and operational risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - P0 start order and baseline timing

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000895-p0-start-order-and-baseline-timing
**Version:** 0.224.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | Check 15 fails a fixture log that holds a `Run mode:` line | low | low | The check applies only to a log at `plan/current/build-log.md`. Run the build-log suites in P2. | open |
| R-002 | technical | An edit drops a phrase that an `assert_rule` pin reads in `p0-start-sentinel` or `p0-start-baseline` | medium | low | Add sentences and keep the old text. Run the pinning suites listed under Test impact. | open |
| R-003 | operational | A CI log format differs from the assumed timestamp prefix | medium | low | The step falls back to the local suite run. | open |
| R-004 | operational | A P3 line edit in `SKILL.md` pushes a size cap | low | medium | Add the sentence to an existing line. Run the cap suites. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Ship runs `build-log-check.mjs` before the archive removes the run files | Check 15 reports a false gap | open |
| A-002 | A CI log line starts with an ISO-8601 timestamp and one space | The CI route fails and the step runs the suite locally | open |
