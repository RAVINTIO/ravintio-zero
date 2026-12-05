---
title: "Verification Report - Ship order and one full suite run"
summary: "What the step ran to check each acceptance criterion, and what it saw."
status: "active"
version: "0.1.0"
---
# Verification Report - Ship order and one full suite run

## What ran

- `suite-reuse.mjs check` on the real output of the P2 suite run, in a clone of the tested commit and on the moved branch
- `suite-reuse.mjs check` on the baseline output, which the old clone script wrote
- `docs-check.mjs ship` against the initiative branch, before the ADR index row exists

## Criteria

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1: the index comes first | Read both ship skill copies with the new suite, and ran the docs check | verified | The docs check reports `docs/decisions-index.md` as not updated while ADR 0386 has no row. Ship Step 3 adds the row first. |
| REQ-002 AC-1: the stop names and reads a proof output | Read the rule `p3-live-run-output` with the new suite | verified for the rule text | The behaviour of an agent at a live-run stop is not-verifiable here, because this step has no live run. |
| REQ-003 AC-1: the clone run names what it tested | Read the real P2 output, and ran the new suite | verified | The head line follows the `OS gap:` line. The exit line comes after the totals. |
| REQ-003 AC-2: P3 reuses only a matching, finished run | Ran the script on real outputs | verified | Clone of the tested commit: `reuse:`, exit 0. Moved branch: `run:`, exit 1. Output with no head line: `run:`, exit 1. |
| REQ-003 AC-3: the skills use the check | Read the three rules in both trees with the new suite | verified for the rule text | The installed copies under `.claude/` keep the old text until setup runs. |
| NFR-001: the check is fast | The new suite times one check | verified | Under 5 seconds |

## Defect found by execution

The first check of the real P2 output exited 1. The harness task file adds `[exited with code N]` after the clone exit line. The first version of the script required the exit line last. The script now accepts that one trailer with the same code.

## Coverage

| Requirement | Test |
|-------------|------|
| REQ-001, REQ-002 | `test-0000747-req-001-002-ship-and-live-run-text.sh`, 5 cases |
| REQ-003 | `test-0000747-req-003-suite-reuse.sh`, 68 cases |
