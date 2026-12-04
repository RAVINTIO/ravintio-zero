# Verification report - 0000659-activate-waits-for-first-check

The agent ran `initiative-activate.mjs` against scratch git repos with a fake `gh` on `PATH`. The fake lists a check on the poll, never, late, or fails.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Script with two empty polls and a 1 second gap | verified | exit 0, three polls logged, the watch call follows the third poll and precedes the merge call |
| REQ-001 AC-2 | Script with a check on the first poll | verified | exit 0, one poll logged |
| REQ-001 AC-3 | Rerun after a blocked run | verified | output says it resumes, one poll logged, the merge call follows |
| REQ-002 AC-1 | Script with no check, a 2 second limit, a 1 second gap | verified | exit 1, output holds `I-B Activate: Blocked: PR #7 shows no check after 2 seconds`, the log holds no merge or watch call |
| REQ-002 AC-2 | Script with no check and a limit of 0 | verified | exit 1, one poll logged, `Blocked:` printed |
| REQ-002 AC-3 | Script with a failing poll and a limit of 0 | verified | exit 1, `Blocked:` printed, no merge call |
| REQ-003 AC-1 | `test-0000659-req-003-rule-text.sh` | verified | rule `coord-activate-command` holds each term |

The two existing activate suites and `test-0000043-req-003-roadmap-activate.sh` still pass with the updated fakes.
