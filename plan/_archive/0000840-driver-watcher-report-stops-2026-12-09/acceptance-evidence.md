---
title: "Acceptance evidence - 0000840-driver-watcher-report-stops"
summary: "Results of the checks and the execution evidence for step 21."
---
# Acceptance evidence - 0000840-driver-watcher-report-stops

## Checks

- Full suite in a clean clone of `HEAD`: 630 feature suites and 19 regression suites passed, 0 failed. The baseline had 0 failures.
- Lint: `prose-check.mjs check`, `pack-facts.mjs --check`, and `sync-installed.mjs --check` exit 0. `docs-check.mjs check` and `docs-check.mjs ship` exit 0.
- Self-corrections: 2. The driver header pin in `test-0000511-req-001-003-stop-summary.sh` failed in the first full run, and the queue-branches stub folder lacked the new resolver module. The agent widened the first pin and added the file to the second stub.

## Security

- Critical findings: 0. High findings: 0. Overall rating: Low. See `plan/current/security-report.md`.

## Execution evidence

- REQ-001 to REQ-013: verified. See `plan/current/verification-report.md`.
- A real `pipeline-wait.mjs` run with a stub `gh` that reads `CONFLICTING` prints `pipeline-wait: conflict: PR #7 conflicts with its base` and exits 2.
- A real import of `shared-files.mjs` shows the three approved files in `SHARED_DOCS`, and `isShared('docs/how-zero-works.md')` is false.

## Docs edit pass

- Changed docs: `docs/architecture-overview.md`, `docs/decisions-index.md`, `docs/how-zero-works.md`, and ADRs 0395 to 0397.
- Cycles: 1. The changes are short insertions, so no subagent ran. `prose-check.mjs check --files` exits 0 for the three living docs.

## For the reviewer

- The `Suite concurrency` default of 2 comes from the backlog entry. The step took no wall-clock measurement (ADR 0396).
- The counts line keeps `running` as the total and appends `stopped {s}`, because three suites pin `running {u}`.
- The human approved all three candidate files of entry 0000823 on 2026-12-09. They joined `SHARED_DOCS`.
