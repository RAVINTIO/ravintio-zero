---
title: "Postmortem: 2026-12-13 - CI failed on pin suites that P3 did not run"
summary: "A blameless record of why three pin suites failed in CI after P3 passed, and the actions that close the gap."
status: "closed"
---
# Postmortem: 2026-12-13 - CI failed on pin suites that P3 did not run

> Path: `plan/postmortems/2026-12-13-ci-failed-on-unrun-pin-suites.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** failed CI run
**Feature:** 0000880-closing-push-waits-for-the-pipeline-run
**Date:** 2026-12-13

## Summary

Three suites failed in the `bash-suites` job of PR 345. Each pinned a file that the step changed, and none was on the plan's test impact list. CI went red once and one fix push made it green again.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-13T12:15Z | P3 ran 26 touched and pinned suites and all passed. | `plan/current/build-log.md` line `Tests run: 26 touched and pinned suites` |
| 2026-12-13T12:18Z | The agent raised PR 345. | PR 345 |
| 2026-12-13T12:25Z | `bash-suites` failed on `test-0000036-req-001-003-runner.sh`, `test-0000743-req-001-002-p2-checks.sh`, and `test-0000753-req-001-trace-process-reference.sh`. | CI run 49108551801, `Failed suites:` list |
| 2026-12-13T12:26Z | The suites failed locally for two causes. The runner's known-file list lacked `helpers/pipeline-wait-stub.sh`. The how-zero-works trace pinned the changed step wording and rule text. | `ravintio-zero/tests/run-tests.sh`, `ravintio-zero/tests/fixtures/how-zero-works-trace.tsv` |
| 2026-12-13T12:27Z | The fix commit re-recorded the trace and listed the helper. | commit `5429f248` |

First missed chance to catch it: the P1 test impact table. It named suites for the changed text and scripts. It left out the runner pre-flight and the trace, which read the new helper and the edited doc.

## 5 whys

1. The `bash-suites` job failed on three suites.
2. The suites read a new helper file and an edited doc, and the step had not updated their pins.
3. P1 and P3 chose suites by the files the step edited, so suites that scan whole folders did not appear.
4. No step ran the runner pre-flight or the trace check over the changed tree before the PR.
5. The test impact table has no row for suites that scan a whole folder or a whole doc.

**Gap:** the plan's test impact table and the P3 test step pick suites by edited file, so folder-wide and doc-wide pins go unrun until CI.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Register the helper in the runner and re-record the trace. | done | step 4 | `ravintio-zero/tests/run-tests.sh`, `ravintio-zero/tests/fixtures/how-zero-works-trace.tsv` | The three suites pass locally and in CI | commit `5429f248` |
| preventive | none, because the initiative chart already tells a step to run the suites for the files it touches and leave the full run to CI. | none | n/a | n/a | n/a | n/a |
| detective | none, because CI caught the failure before any merge and the closing push stayed unsent. | none | n/a | n/a | n/a | n/a |
