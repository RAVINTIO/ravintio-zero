---
title: "Changelog: 0000746-build-log-check-fixes"
summary: "The build log check skips merged commits in check 13, checks one unit at its Done line, and allows 5 seconds of clock skew."
status: "active"
version: "0.1.0"
---
# Changelog (0000746-build-log-check-fixes, 5 Dec 2026)

**Feature:** Build log check fixes
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- Check 13 of `build-log-check.mjs` reads the first-parent line without merges, as check 10 does.
- `build-log-check.mjs --unit {unit}` runs check 7 for one unit. It exits 0, 1, or 2.
- The implement skill runs that command after each `Done:` line and fixes each finding before the next unit.
- Check 6 allows 5 seconds of clock skew in place of 60. Its finding names the line and both times.
- Checks 10 and 13 share one commit lookup.
- ADR-0387 records the decision.
- Both pack trees gain three suites, `test-0000746-req-*.sh`.

## Why

A merged base commit could move check 13. A missing `RED:` line surfaced only after P2 closed. Two steps of initiative 0000613 logged times that had not yet happened. Backlog entries 0000680, 0000711, and 0000731 asked for the three fixes.

## Deviations

- The three test writers ran in one parallel batch, and one implementer built the three requirements, because they share one script.
- One anchor line in the implement skill joined its bullet to stay under the skill line cap.
- Hooks blocked three calls. The build log records each one and the route the agent took.

## Validation results

- A clean-clone run passed 601 feature suites and 19 regression suites.
- The baseline passed with no failure.
- The security review found three low findings and no critical or high finding.

## Skipped phases

None.
