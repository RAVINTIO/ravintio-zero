---
title: "PR body - 0000749-hook-rejects-ready-without-file"
summary: "The pull request description for step 16."
status: "active"
version: "0.1.0"
---
## Summary

- A step session can no longer end on a `Ready:` reply with no ready file.
- The `check-reply-writing` Stop hook runs `initiative-ready.mjs --check` for each Ready claim. It blocks the stop unless the check confirms the file.
- The writing notes stay advisory. Setup wiring does not change.

## Key decisions

- ADR-0390: the existing reply hook gains the one blocking check.
- A check that cannot run also blocks. A repeat stop blocks again, and a `Blocked:` reply is always a way out.

## Validation

- 18 of 18 acceptance criteria behaved as written.
- 90 affected suites passed in a clean clone. CI runs the full suite.
- The baseline passed 603 feature suites and 19 regression suites.
- No live Claude Code session ran the new hook.

## Test plan

- `test-0000749-req-001-ready-claim-check.sh`

## Filed

- 0000802 and 0000803 from the queue
- 0000804 and 0000805 from the run
