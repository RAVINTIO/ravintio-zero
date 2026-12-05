---
title: "Changelog: 0000744-runner-named-suites"
summary: "run-tests.sh runs named suites and limits the time of each suite."
status: "active"
version: "0.1.0"
---
# Changelog (0000744-runner-named-suites, 5 Dec 2026)

**Feature:** The runner runs named suites
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `run-tests.sh` takes suite names as arguments and runs only those suites, with the environment of a full run.
- Each suite has a time limit of 1800 seconds. `RAVINTIO_SUITE_TIMEOUT` replaces it. Without `perl`, the runner sets no limit.
- At the limit, the runner stops the suite and its child processes. It names the suite under `Timed out suites:`.
- Only exit 0 passes a suite. Before, the runner counted a suite that exited 2 as a skip.
- The implement skill tells a step to name affected suites to the runner.
- Both pack trees gain two suites, `test-0000744-req-001-003-named-suites.sh` and `test-0000744-req-001-skill-text.sh`.

## Why

A step ran affected suites in a hand-written loop. One suite then failed 3 assertions, and one search stopped responding. Backlog entry 0000726 asked for both changes.

## Deviations

None.

## Validation results

Pending P3.

## Skipped phases

None.
