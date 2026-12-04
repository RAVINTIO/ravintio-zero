---
title: "Risk Register - Build log check rejects out-of-order markers"
summary: "Technical, operational, and security risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Build log check rejects out-of-order markers

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that identifies a new risk)
**Feature:** 0000617-build-log-marker-order
**Version:** 0.153.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | The batch check fails a valid log where a unit logs its RED and GREEN at one time, as a docs unit does. | medium | medium | The check counts distinct units and fails at three, so a single docs unit passes. | open |
| R-002 | technical | The early-complete check fails this step's own ship, because the changelog commit lands after the `Complete: P4` line. | medium | medium | P4 writes the changelog before Step 3 logs `Complete: P4`. The step's own ship run is the final check. | open |
| R-003 | technical | An existing suite holds a fixture log with three units at one time and now fails. | medium | low | P2 runs the suites that name the check and updates each fixture in the same unit, with a `Rework:` line. | open |
| R-004 | operational | Squash merges collapse the commit times, so the check gives a wrong result on an archived log read inside git. | low | low | The archived-log test copies the log outside git, where the git checks skip. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Ship runs the check before the archive. | A P4 archive rule would fail every step. | open |
| A-002 | Archived logs of clean steps carry real times in order. | The archived-log test fails and P2 picks another clean log. | open |
