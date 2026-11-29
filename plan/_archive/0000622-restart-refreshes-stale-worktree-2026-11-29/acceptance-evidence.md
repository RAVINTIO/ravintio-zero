---
title: "Acceptance Evidence - 0000622-restart-refreshes-stale-worktree"
summary: "Checks, security, and execution evidence for step 9 of initiative 0000613."
status: "active"
version: "0.1.0"
---
# Acceptance Evidence - 0000622-restart-refreshes-stale-worktree

## Checks

- The three new suites pass in a clean clone of `HEAD`: 11, 39, and 10 checks.
- Nine impact suites pass in the same clone. Two watcher suites carry updated pins.
- The chart decision leaves the full suite to CI. The P3 report says so.
- `test-0000555-req-002-driver-pause.sh` and `test-0000450-req-004-report-format.sh` fail on the base commit too.
- The agent made no self-correction cycle.

## Security

- 5 findings, all Low. No critical or high finding. See `plan/current/security-report.md`.

## Execution

- 9 criteria verified by running the scripts against fixture repos.
- A live `initiative-watch.mjs --once` run named the step's own phase.
- The real `gh` answer for a live PR is `not-verifiable` before a real step ends with no `ready` file.

## Docs edit pass

- Changed docs: `docs/architecture-overview.md` and the changelog.
- Cycles: 1. Changes: 0. `prose-check.mjs` exit code: 0.
