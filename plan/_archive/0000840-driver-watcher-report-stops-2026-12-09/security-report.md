---
title: "Security report - 0000840-driver-watcher-report-stops"
summary: "Security review of the status, watcher, driver, wait, slot, and resolver changes."
---
# Security report - 0000840-driver-watcher-report-stops

**Overall risk rating:** Low

## Findings

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| A suite slot lock file stays if a run ends on `SIGKILL` | `ravintio-zero/scripts/clean-clone-test.mjs` | Low | The next run counts a holder with a dead process id as free and removes its file. |
| The watcher reads `ps` output as data and could print a long command | `ravintio-zero/scripts/initiative-watch.mjs` | Low | It prints only a suite file name that matches `test-*.sh`, or `full suite`. |
| The resolver could widen the shared file list | `ravintio-zero/scripts/shared-doc-resolver.mjs`, `ravintio-zero/scripts/shared-files.mjs` | Low | `SHARED_DOCS` holds only the three files the human approved on 2026-12-09, matching is exact, and a suite asserts both. Risk R-001. |

## Review areas

- **Injection points:** each git, gh, and ps call takes an argument array. Log text, record text, and `ps` output reach no shell and no path. The status script and the watcher cut each printed line and strip control characters.
- **Credential handling:** no change touches a token, key, or environment secret. The stop record keeps mode 600.
- **Path traversal:** the status script, the watcher, and the driver refuse a symlinked plan path or record. The resolver matches a path by exact equality and rejects `..`, a suffix, and a case variant.
- **Dependency risk:** no dependency changed. Each script imports Node built-ins only.
- **Data exposure:** the heartbeat adds a suite file name and an age. The stop event prints the stop line that the status script already prints.
- **Findings S-001 to S-006:** the step closes all six. `saveRecord` cannot throw and the comment scan runs in linear time. The driver reads at most 2 MB. A free resume needs a record, and a record binds to its log.

## Risk register

- R-001 (the resolver widens the list): mitigated. The list holds only the three human-approved files.
- R-002 (the driver change breaks the live stop suites): mitigated. The full run passes.
- R-003 (the step edits the driver that runs it): open and accepted. The driver restarts after the merge.
- R-004 (the slot default has no measurement): open and accepted. ADR 0396 records it.
- R-005 (`ps` misses a suite on another OS): open and accepted.

## Top actions before production

None. Critical findings: 0. High findings: 0.
