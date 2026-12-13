# Verification report - 0000883 ids stay unique during a run

The agent ran each changed script against real git repos that the suites build in temporary folders. No mock replaces git. A fake `gh` stands in for GitHub in the wait and activate suites.

| Requirement | Criterion | Method | Outcome | Evidence |
|-------------|-----------|--------|---------|----------|
| REQ-001 | AC-1 to AC-3 | Ran `reserve-id.mjs` in a main tree and a worktree | verified | `test-0000883-req-001-sibling-counters.sh`: 0000150 then 0000151, a lone tree prints 0000100 and 0000101, a symlink and a text counter warn |
| REQ-002 | AC-1 to AC-3 | Ran `backlog-slug-check.mjs` against the target, a worktree, and a bare origin | verified | `test-0000883-req-002-slug-filing-check.sh`: exit 1 names the entry, the worktree, and the branch |
| REQ-003 | shared read | Ran both id scripts through `initiative-branch.mjs` | verified | `test-0000883-req-003-shared-branch-module.sh` |
| REQ-004 | AC-1 to AC-3 | Ran `backlog-uncommitted.mjs` with a stand-in reserve script that edits a file mid-run | verified | `test-0000883-req-004-renumber-reread-and-report.sh`: exit 1, the file is named, the new text stays, `Ids renumbered: 0000090 to 0000102` |
| REQ-005 | AC-1 to AC-3 | Ran both scripts with no origin URL, a hostile `uploadpack` value, and a folder name with U+202E and U+2028 | verified | `test-0000883-req-005-fetch-and-output-safety.sh`: local counter used, no marker file, no format character printed |
| REQ-006 | AC-1 to AC-3 | Ran `id-collisions.mjs` on merged repos | verified | `test-0000883-req-006-id-collisions-hardening.sh`: `src/app.js` keeps the old id, `docs/[ab].md` alone is staged, a non-ancestor `--ours` exits 2 with one line |
| REQ-007 | AC-1 to AC-3 | Ran `pipeline-wait.mjs` and `initiative-activate.mjs` with a symlink, a large file, a dangling link, and a tiny poll value | verified | `test-0000883-req-007-wait-and-activate-reads.sh`: `pipeline-wait: failed`, the wait runs, at most 4 `run list` calls in 3 seconds |
| REQ-008 | AC-1 and AC-2 | Ran `initiative-queue.mjs check` with `--base --output=x` and `--base main` | verified | `test-0000883-req-008-queue-base-value.sh`: exit 1, the value is named, no file `x` |

Full suite in a clean clone of `569a5e33`: 648 feature suites passed, 19 regression suites passed, 0 failed. The output sits at `.t/suite-0000883.out`. `suite-reuse.mjs check` exits 0 for the commit. `archetype-gates.mjs` reports no gates installed. Every criterion is `verified`. None is `not-verifiable`.
