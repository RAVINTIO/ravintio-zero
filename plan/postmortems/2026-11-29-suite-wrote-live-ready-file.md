---
title: "Postmortem: 2026-11-29 - suite wrote the live ready file"
summary: "A new suite ran a fixture stub with the step's live control variable, so the stub wrote a false ready file into the live control folder."
status: "closed"
---
# Postmortem: 2026-11-29 - suite wrote the live ready file

> Path: `plan/postmortems/2026-11-29-suite-wrote-live-ready-file.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** P2 self-correction
**Feature:** 0000621-working-step-sandbox
**Date:** 2026-11-29

## Summary

At 10:53 a suite that step 8 added wrote `101` to `plan/.initiative-control/step-8/ready`. The step had not finished, so the file could have queued a false merge. The coordinator removed the file before the queue acted.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-29T10:53 | The new serial-path helper `sandbox-serial.sh` wrote its stub to `$WORK/bin/claude`. The scheduler fixture already wrote its stub to that path, so the scheduler stub ran in serial mode. | `ravintio-zero/tests/helpers/sandbox-serial.sh`, `ravintio-zero/tests/helpers/scheduler-fixture.sh` |
| 2026-11-29T10:53 | The serial path passes the inherited `RAVINTIO_INITIATIVE_CONTROL` to its child. The scheduler stub wrote `100 + n` to that folder. | queue item `step-8-control-leak`, `scheduler-fixture.sh` `ready()` |
| 2026-11-29T10:54 | The agent moved the serial stub to `$WORK/sbin`. The suites then passed, and no step ran for the leak. | build-log lines for U1 |
| 2026-11-29T11:20 | The coordinator's queue item named the leak. | `plan/.initiative-queue/step-8-control-leak/item.md` |

First missed chance to catch it: the 10:53 test run. A suite that starts a fixture driver has no check that the three `RAVINTIO_INITIATIVE_` variables are unset.

## 5 whys

1. A suite wrote a false `ready` file into the live control folder.
2. The fixture stub writes to `$RAVINTIO_INITIATIVE_CONTROL`, and the serial driver passes the inherited value to its child.
3. The step session runs suites by hand, so the live value stays in the environment.
4. Only `run-tests.sh` clears `RAVINTIO_` variables. A suite run by hand never goes through it.
5. No suite, helper, or standard requires a fixture suite to clear the control variables itself.

**Gap:** fixture suites rely on the runner to clear the initiative variables, and nothing checks a suite run by hand.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | The runner, the serial helper, and each 0000621 suite clear `RAVINTIO_INITIATIVE_ROOT`, `RAVINTIO_INITIATIVE_CONTROL`, and `RAVINTIO_INITIATIVE_QUEUE`. | done | step 8 | `ravintio-zero/tests/run-tests.sh` | `test-0000621-req-005-no-live-control-writes.sh` | cc827c86 |
| preventive | none, because the new suite pins the runner line and the two driver suites. A rule for every older fixture suite needs its own entry. | none | none | none | none | none |
| detective | The new suite runs two fixture driver suites with a live-looking control folder and fails if the folder gains a file. | done | step 8 | `ravintio-zero/tests/test-0000621-req-005-no-live-control-writes.sh` | the suite itself | cc827c86 |
