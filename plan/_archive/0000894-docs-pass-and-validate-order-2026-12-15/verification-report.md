---
title: "Verification Report - 0000894-docs-pass-and-validate-order"
summary: "Execution evidence for each acceptance criterion."
---
# Verification Report - 0000894-docs-pass-and-validate-order

## What ran

- The new suites ran through `run-tests.sh` in the worktree.
- `suite-reuse.mjs check` ran against the saved P2 suite output.
- The P2 full suite ran in a clean clone of `0bff9e38`.

## Criteria

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1, AC-2 | New suite, rule text check | verified | `test-0000894-req-001-003` passes 12 checks |
| REQ-001 AC-3 | Rule text check | verified | `implement-docs-pass-before-suite` holds the `Skipped:` line |
| REQ-002 AC-1, AC-2 | New suite, rule text check | verified | Both rules name `docs-check.mjs check` and the suites that name a doc |
| REQ-003 AC-1, AC-2, AC-3 | New suite, line order in the fast batch | verified | The review line precedes the suite line. The wait rule keeps its terms. |
| REQ-004 AC-1, AC-2, AC-3 | Hand-written outputs through the script | verified | `test-0000894-req-004-005` passes 11 checks, 7 failed before the edit |
| REQ-005 AC-1 | Repository with a replace ref | verified | The check prints `run:` for a changed file behind the ref |
| REQ-005 AC-2 | `core.fsmonitor` hook that writes a marker | verified | The marker is absent after the check |
| REQ-005 AC-3 | Rule text check | verified | Both rules hold `sh -c '{command}'` and no double-quoted form |
| Live check of the script | CLI run on the saved P2 output | verified | Exit 1 and `run: a file outside plan/current/ differs from the tested commit`, because the strict-mode ack changed `plan/.orchestrator-ack` |
| Missing output file | CLI run | verified | Exit 1 and `run: cannot read the output file` |
