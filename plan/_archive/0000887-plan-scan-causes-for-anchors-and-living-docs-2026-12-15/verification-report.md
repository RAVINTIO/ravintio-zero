# Verification Report - 0000887-plan-scan-causes-for-anchors-and-living-docs

The agent ran the suite for this step and grepped the edited reference file. No service started.

## Criteria

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 placement sentence | grep of the reference file | verified | One match for `after the last bullet of the rule above it` in `piv-cause-anchor-edit` |
| REQ-001 AC-2 existing pins | ran `test-0000620-req-001-002-anchor-edit-cause.sh` | verified | Suite passed |
| REQ-002 AC-1 enclosing rule grep | grep | verified | One match each for `inside the text of an anchored rule` and `assert_rule {enclosing id}` |
| REQ-002 AC-2 listing instruction | read the bullet | verified | The sentence ends with `list each match` |
| REQ-003 AC-1 embedded bare repository | grep | verified | One match in `piv-cause-diff-reader` |
| REQ-003 AC-2 existing pins | ran `test-0000577-req-001-diff-reader-cause.sh` | verified | Suite passed |
| REQ-004 AC-1 section grep | grep | verified | One match for `orch_section` in `piv-cause-reference-edit` |
| REQ-004 AC-2 existing pins | ran `test-0000567-req-001-002-size-cap-frozen-lines.sh` | verified | Suite passed |
| REQ-005 AC-1 guard suite named | grep | verified | One match for `test-0000314-req-003-suite-keeps-step-logs.sh` |
| REQ-005 AC-2 existing pins | ran `test-0000627-req-001-new-test-source-copy.sh` | verified | Suite passed |
| REQ-006 AC-1 living doc edit | grep | verified | One match for `Living doc edit` in `piv-cause-fixture-pinned` |
| REQ-006 AC-2 scan cap | counted non-blank lines of the scan section and the reference file | verified | 25 lines, cap 25 |
| REQ-006 AC-3 trees match | `cmp` on the reference file and the new suite | verified | Both pairs identical |

## Suite runs

- Affected suites: 22 passed, 0 failed.
- Full clean-clone run at the end of P2: 654 passed, 0 failed. The base commit gave 653 passed, 0 failed.
- `not-verifiable` criteria: none.
