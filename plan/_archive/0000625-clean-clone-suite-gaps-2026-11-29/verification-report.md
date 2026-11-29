# Verification Report - 0000625-clean-clone-suite-gaps

## What ran

The agent ran `node ravintio-zero/scripts/clean-clone-test.mjs` over the six suites that the step touches. The script clones `HEAD` into a throwaway folder, runs each suite there, and removes the clone. A fresh clone sets no `core.hooksPath` and holds the stale `origin/initiative/0000312-guards-history-and-test-noise` ref.

## Criteria

| Criterion | Method | Outcome | Observation |
|-----------|--------|---------|-------------|
| AC-001 Hooks path skip | Ran `test-0000037-req-004-remove-old-folder.sh` in the clean clone | verified | Exit 0, 4 passed, 0 failed, one `SKIP:` line that names `core.hooksPath`. |
| AC-001 Wrong value fails | Ran `test-0000625-req-001-hooks-path-skip.sh`, which sets `core.hooksPath` to `other/hooks` | verified | The copied suite prints a `FAIL:` line. |
| AC-002 Stale ref | Ran `test-0000318-req-004-merge-guard-pinned.sh` in the clean clone | verified | Exit 0, 15 passed, 0 failed, one `SKIP:` line that names the ref. |
| AC-002 Widened hook fails | Ran `test-0000625-req-002-merge-guard-pin.sh`, which points `MERGE_GUARD` at an allow-all hook | verified | The copied suite prints `FAIL:` lines that include the `--merge` check. |
| AC-003 Repo root | Ran `test-0000450-req-004-report-format.sh` in the clean clone | verified | Exit 0, 8 passed, 0 failed. |
| AC-003 Missing doc fails | Ran `test-0000625-req-003-repo-root.sh`, which removes `docs/architecture-overview.md` | verified | The copied suite prints a `FAIL:` line for the status script. |

## Notes

- Before the fix, the same clean clone reported the three failures. The agent reproduced them in a throwaway clone at P1 and saw `req-004 (b)`, the AC-3 diff, and `req-004 AC-4` fail.
- The six runs pass in the clean clone, so `baseline-failures.mjs check` has no `new:` line to report for these suites.
