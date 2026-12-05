---
title: "Changelog - 0000747-ship-order-and-suite-reuse"
summary: "Ship indexes ADRs first, live runs name a proof output, and P3 can reuse the P2 suite run."
status: "active"
version: "0.1.0"
---
# Changelog (0000747-ship-order-and-suite-reuse, 05 Dec 2026)

**Feature:** Ship order and one full suite run
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- Ship Step 3 accepts the run's ADRs and indexes them before the docs check.
- Each live-run stop names one output of the work under test. P3 reads it before the stop passes.
- P2 runs its full suite in a clean clone. The clone script prints the commit, the command, and the exit code.
- The new `suite-reuse.mjs` script lets P3 reuse that run when the tested tree has not moved.

## Why

Ship failed its own docs check on a fresh ADR. A live run passed on an exit code while it built nothing. Each full suite run takes about 30 minutes or more.

## Deviations

- The script is stricter than the requirement first asked. It also refuses a one-shard run, an exit code above 1, and a moved `HEAD`.
- It accepts one trailer line that the Claude Code task file adds after the exit line.

## Validation results

- The last full local run in a clean clone passed 595 feature suites and 19 regression suites, before the base merge.
- After the base merge, the new suites and six related suites passed. CI runs the full suite on the pull request head.
- The security review found no critical or high issue. Backlog entry 0000776 holds the open low findings.

## Skipped phases

None.
