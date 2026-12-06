---
title: "Postmortem: 2026-12-06 - A workflow edit broke a text ban the plan scan missed"
summary: "The new CI job named the eval runner, and a suite that bans that text in any workflow failed in the full run."
status: "open"
---
# Postmortem: 2026-12-06 - A workflow edit broke a text ban the plan scan missed

> Path: `plan/postmortems/2026-12-06-workflow-edit-missed-a-text-ban.md`. Written by `ravintio-postmortem`.

**Trigger:** P2 self-correction
**Feature:** 0000751-ci-runs-langfuse-client-tests
**Date:** 2026-12-06

## Summary

The new `eval-langfuse-client` job set `EVAL_RUN` to the runner path. `test-0000642-req-001-002-runner.sh` fails any workflow that names `eval-run`. The full suite found it. The fix cost one extra full run of about 35 minutes.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-06T02:46:56Z | The plan lists suites for a workflow edit by grep of `ravintio.yml` | `plan/current/execution-plan.md`, section Test impact |
| 2026-12-06T02:51:21Z | The job suites and 33 named suites pass | build-log line `GREEN: unit-2` |
| 2026-12-06T04:10:31Z | The full suite fails one suite: `no workflow file names eval-run` | build-log line `Tests run: full suite: 604 passed, 1 failed` |
| 2026-12-06T04:10:31Z | The step moves the runner path into a suite variable | commit a1e36c1d |
| 2026-12-06T04:43:49Z | The second full suite passes | build-log line `Tests run: full suite: 605 passed, 0 failed` |

First missed chance to catch it: the Test impact scan of P1. It greps for the workflow file name, not for the text the edit adds.

## 5 whys

1. The full suite failed after the unit suites passed.
2. The failing suite bans the text `eval-run` in every workflow, and the scan never listed it.
3. The scan greps tests for `ravintio.yml`, and this suite reads the whole workflows folder.
4. The cause `piv-cause-workflow-job` names the file and not the names that an edit adds.
5. The plan skill has no step that greps the tests for each new name a workflow edit adds.

**Gap:** the plan scan for a workflow edit lacks a grep for the names that the edit adds.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Read the runner folder from `EVAL_SCRIPTS`, so no workflow text names the runner | done | step 18 | `.github/workflows/ravintio.yml` | `test-0000642-req-001-002-runner.sh` | a1e36c1d |
| preventive | Extend the workflow cause of the plan scan to grep the tests for each added name | filed | pack maintainer | `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | a plan skill text suite | 0000816 |
| detective | none, because the full suite run before P2 closes found the failure | none | step 18 | none | none | none |
