---
title: "Changelog: 0000751-ci-runs-langfuse-client-tests"
summary: "A CI job installs the locked Langfuse packages and runs the real client tests."
status: "active"
version: "0.1.0"
---
# Changelog (0000751-ci-runs-langfuse-client-tests, 6 Dec 2026)

**Feature:** CI runs the real Langfuse client tests
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- The `eval-langfuse-client` job in `ravintio.yml` runs `npm ci --ignore-scripts --prefix ravintio-zero/scripts/eval-langfuse`.
- The job then runs `test-0000643-req-007-rejected-upload.sh` against its local stub server.
- With `RAVINTIO_REQUIRE_LANGFUSE=1`, that suite fails if the packages are absent.
- Two new suites check the job and the switch, in both test trees.
- The test README, the evaluation standard, and the architecture overview describe the job.
- ADR-0389 records the decision.

## Why

CI installed no package, so the real client tests skipped there. A package upgrade that broke `sdk.mjs` passed CI. Backlog entry 0000720 asked for the job.

## Deviations

- The first plan joined the switch and the job in one unit. The step split it, so that each unit changes one file.
- The job first set `EVAL_RUN` to the runner path. `test-0000642-req-001-002-runner.sh` bans that text in any workflow. The client suite now reads `EVAL_SCRIPTS`, and the workflow names no runner.

## Validation results

- A clean-clone run of the final tree passed 605 feature suites and 19 regression suites.
- The baseline held 0 failures, so the run inherits none.
- The security review found no critical or high finding.
- The job itself runs on GitHub only. The first CI run of the pull request checks it.
- The step filed backlog entries 0000802 and 0000811.

## Skipped phases

None.
