---
title: "Verification Report - 0000627-plan-names-both-test-trees"
summary: "Execution evidence for the two acceptance criteria of REQ-001."
---
# Verification Report - 0000627-plan-names-both-test-trees

## Set-up

The step needs no service. The agent ran the new suite in the installed tree and in the source tree, and read the edited rule line.

## Criteria

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1: the cause names the source copy | Ran `test-0000627-req-001-new-test-source-copy.sh` in `ravintio-zero/tests/`. Read the `piv-cause-new-test-file` line at `test-impact-causes.md:11`. | verified | The suite exits 0 with 5 passed. The line names `src/ravintio-zero/tests/`, `sync-installed.mjs`, and `second write target`. |
| REQ-001 AC-2: the scan keeps its size and the trees match | Ran the same suite from `src/ravintio-zero/tests/`. Ran the eleven impact suites. | verified | The scan holds 22 lines. `cmp` finds the two reference copies and the two test copies identical. |
| U-2: the architecture overview describes the sentence | Searched `docs/architecture-overview.md` for `0000627` | verified | The file holds 2 matches, and the `Last updated:` line names this feature. |

## Not verifiable

None.
