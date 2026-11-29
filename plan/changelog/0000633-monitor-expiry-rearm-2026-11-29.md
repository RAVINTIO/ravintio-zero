# Changelog (0000633-monitor-expiry-rearm, 29 Nov 2026)

**Feature:** Name the monitor expiry and re-arm
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- Rule `p0-start-baseline` of Discovery Start Actions and rule `orc-p3-fast-suite-wait` of the validate skill each have two more sub-bullets. One names the background command wait. The other names the 10-minute Monitor expiry and the re-arm.
- One suite covers both rules. ADR-0361 records the decision.

## Why

A Monitor expires after 10 minutes with no event, also in persistent mode. A 30-minute suite in step 0000557 needed three re-arms, and each cost a turn. Backlog entry 0000591 filed the gap.

## Deviations

- The agent ran units U-001 and U-002 inline and dispatched no subagent, because each unit is one small change.
- The `build-log-mark.mjs` script wrote the `RED:` line after the phase separator. The agent moved it into the P2 block. Backlog entry 0000593 covers the script.

## Validation results

- The new suite and the 18 impact suites pass.
- The P0 baseline run result is in the build report.

## Skipped phases

None.
