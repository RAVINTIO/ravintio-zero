# Security Report - 0000737-driver-live-stops-and-resumes

**Feature:** 0000737-driver-live-stops-and-resumes
**Version:** 0.195.0 planned

## Summary

**Overall Risk Assessment:** medium
**Components Reviewed:** ravintio-zero
**Review Scope:** code review of the driver and `step-stops.mjs` by one fresh subagent

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | medium | config | ravintio-zero | `saveRecord` can throw from its cleanup if a folder sits at the temp path (`step-stops.mjs:184`). The driver can then exit and lose the stop. | Make the cleanup and `observe` unable to throw. Report a failed save. | open |
| S-002 | medium | config | ravintio-zero | Any new final `Resolved:` line earns an uncounted resume, with no earlier stop (`step-stops.mjs:152`). A step can get 8 sessions in a driver run, not 3. | Require a recorded stop that cleared in the session, or accept the wider cap. | open |
| S-003 | low | config | ravintio-zero | A folder at the record path, or a deleted or malformed record, loses the stop between driver runs (`step-stops.mjs:162`). | Report a record that the driver cannot save or read. | open |
| S-004 | low | config | ravintio-zero | A held stop can clear from the archived log of an older attempt (`step-stops.mjs:211`). | Bind the record to its log. | open |
| S-005 | low | config | ravintio-zero | The comment pattern is slow on many unclosed comments and can overflow on a very large one (`step-stops.mjs:44`). | Cap the log size and scan in one pass. | open |
| S-006 | low | config | ravintio-zero | The driver reads the whole log on each stream event with no size cap (`step-stops.mjs:208`). | Skip a read if the size and time are unchanged. | open |

The review found no critical or high finding. It found no injection path and no new credential handling.

## Risk register

| Risk | Assessment |
|------|------------|
| R-001 | mitigated, because a `Resolved:` line clears the record |
| R-002 | partly mitigated, accepted |
| R-003 | partly mitigated only, see S-001 and S-003 |
| R-004 | the driver and resume suites passed in P2 |
| A-001 | open |

## Recommendations

1. Fix S-001.
2. Decide S-002. The design says the change widens no guard.
3. Fix S-005 and S-006.
