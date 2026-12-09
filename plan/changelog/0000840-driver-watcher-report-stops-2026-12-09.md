---
title: "Changelog: 0000840-driver-watcher-report-stops"
summary: "The driver and the watcher report every stop and each running suite, and the merge queue resolves three more shared docs."
status: "active"
version: "0.1.0"
---
# Changelog (0000840-driver-watcher-report-stops, 9 Dec 2026)

**Feature:** Driver and watcher report every stop and suite
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- The status script prints each open stop, including a stop asked before the build log exists (REQ-001, REQ-002, REQ-005).
- The heartbeat quotes the last stream event and flags a running suite (REQ-003, REQ-004).
- `pipeline-wait.mjs` exits 2 when GitHub reports a conflicting PR (REQ-006).
- The stop record has a hardening pass for findings S-001 to S-006 (REQ-007, REQ-008).
- A step waits for a suite slot, and the default is 2 slots (REQ-009, ADR-0396).
- `shared-doc-resolver.mjs` keeps the lines that both sides added to a listed doc. `SHARED_DOCS` holds `docs/how-zero-works.md`, `src/ravintio-zero/component.yml`, and `ravintio-zero/component.yml` (REQ-010 to REQ-013, ADR-0397).

## Why

Steps stopped with no report, and a repeat conflict in three shared docs held step 4 for 10 hours.

## Deviations

- The plan expected `SHARED_DOCS` to ship empty. The human approved all three files on 2026-12-09, so the list holds them and ADR-0397, REQ-013, and the standards say so.
- The driver header pin in `test-0000511-req-001-003-stop-summary.sh` needed a wider line window.

## Validation results

- The full suite passed: 630 feature suites and 19 regression suites, 0 failed.
- Security review: 0 critical, 0 high. Overall rating Low.

## Skipped phases

None.
