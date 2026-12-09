---
title: "Postmortem: 2026-12-09 - The driver header grew and a line-count pin failed in the full suite"
summary: "The new driver header pushed the `Summary:` lines past line 200."
status: "open"
---
# Postmortem: 2026-12-09 - The driver header grew and a line-count pin failed in the full suite

> Path: `plan/postmortems/2026-12-09-driver-header-pin-failed-in-full-suite.md`. Written by `ravintio-postmortem`.

**Trigger:** P2 self-correction
**Feature:** 0000840-driver-watcher-report-stops
**Date:** 2026-12-09

## Summary

The new driver header pushed the `Summary:` lines past line 200. `test-0000511-req-001-003-stop-summary.sh` failed in the full suite. The fix cost one extra full run.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-06T16:51:32Z | The step widens the header pin | build-log line `Pin update: test-0000511-req-001-003-stop-summary.sh` |
| 2026-12-06T16:51:41Z | The full suite fails one suite: 629 passed, 1 failed | build-log line `Tests run: full suite: 629 passed, 1 failed` |
| 2026-12-06T16:51:41Z | The step widens the pin and reruns the suite | commit b2368267 |

First missed chance to catch it: The Test impact scan of P1. It did not list suites that read the driver by line number.

## 5 whys

1. The full suite failed after the unit suites passed.
2. A suite reads the first 200 lines of `initiative-run.mjs` for the `Summary:` lines.
3. The step grew the header comment, so the lines moved past 200.
4. The plan scan greps tests for the file name and the rules an edit touches, not for line-count reads of that file.
5. No plan step greps the tests for a fixed line window on a file that the step edits.

**Gap:** The plan scan lacks a grep for tests that read a fixed line window of an edited file.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Widen the pin window in the stop summary suite | done | step 21 | `ravintio-zero/tests/test-0000511-req-001-003-stop-summary.sh` | the full suite | b2368267 |
| preventive | none, because one occurrence does not justify a new scan step | none | none | none | none | none |
| detective | none, because the full suite found the failure before P3 closed | none | none | none | none | none |
