---
title: "Risk Register - Build log check fixes"
summary: "Risks of the three build log check changes."
status: "active"
version: "0.1.0"
---
# Risk Register - Build log check fixes

**Feature:** 0000746-build-log-check-fixes
**Version:** 0.199.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | operational | A running step typed a time up to 60 seconds ahead and now fails ship | low | medium | The finding names both times. Phases read every time from the clock. | open |
| R-002 | technical | An existing suite writes fixture times a few seconds after their commit | low | low | Run each suite that calls the script before P2 closes | open |
| R-003 | technical | Check 13 skips a phase whose artefacts all arrive through a merged sub-branch | low | low | Check 10 already reads the same range. ADR-0387 records the limit. | accepted |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Every phase reads the clock before it writes a time | A true time fails check 6 | open |
| A-002 | Git stores committer time in whole seconds on every runner | The 5-second margin could be too small by under a second | open |
