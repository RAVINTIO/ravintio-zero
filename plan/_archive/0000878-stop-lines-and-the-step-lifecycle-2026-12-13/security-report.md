# Security Report - 0000878-stop-lines-and-the-step-lifecycle

**Feature:** 0000878-stop-lines-and-the-step-lifecycle

> The review is advisory and makes no code changes.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | low | config | ravintio-zero | `initiative-run.mjs` (`descendantsOf`, `endSession`) reads the process tree once, then signals each pid. A pid that exits and is reused in that window receives a signal. The window is about 3 seconds, and the pids come only from the tree of the driver's own child. | Accept. Re-reading the tree before SIGKILL would shrink the window. | accepted |
| S-002 | informational | injection | ravintio-zero | `initiative-watch.mjs` (`suiteRunning`, `cwdOf`, `processAge`) passes a pid from the process list to `lsof` and `ps` through `spawnSync` with an argument array. The pid matches `[0-9]+`. No shell runs. | None. | mitigated |
| S-003 | informational | config | ravintio-zero | `RAVINTIO_RESULT_GRACE_MS`, `RAVINTIO_WATCH_LSOF`, and `RAVINTIO_WATCH_PS` change timing or the program that runs. They need control of the driver's own environment, which already allows any code. | None. | accepted |
| S-004 | informational | data-exposure | ravintio-zero | The watcher and the status script read log text as data and print it. They run nothing from it. The change widens no guard. | None. | mitigated |

## Dependency Audit

No dependency changed.

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| Signal to an unrelated process | pid reuse during the kill wait | initiative-run.mjs | low | medium | Pids come from a parent walk of the child. The REQ-002 AC-3 check proves an unrelated process stays | A pid reused in the 3 second window |

## Recommendations

1. Re-read the process tree before SIGKILL to close S-001.

No critical or high finding is open. The impact suites pass, so no pinned suite reads old text. S-001 covers the risk that a stop reaches a wrong process.
