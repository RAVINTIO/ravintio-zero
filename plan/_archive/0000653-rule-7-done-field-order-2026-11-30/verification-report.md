# Verification report - 0000653-rule-7-done-field-order

The agent ran each script against a log made in a scratch folder.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | `node ravintio-zero/scripts/build-log-check.mjs` on a log with `Done: U1 (inline, primary, none, ...)` and no markers | verified | exit 1, findings name the missing RED and GREEN lines for U1 |
| REQ-001 AC-2, AC-3 | Check on a standard log and on an older Done line | verified | no finding names the unit |
| REQ-002 AC-1, AC-2, AC-3 | Check on swapped fields, docs in the tier field, and a fenced example | verified | findings name the unit and the expected field. The fenced example has none |
| REQ-003 AC-1 | `build-log-mark.mjs Done U1 --class code --tier inline --effort none` on a log with no RED line | verified | exit 2, stderr names `RED: U1`, `cmp` shows the log keeps its bytes |
| REQ-003 AC-2 | The same command after RED and GREEN | verified | exit 0, the suite checks the appended line |
| REQ-003 AC-3 | `Done U1 --class thing` | verified | exit 2, stderr names the class, the log keeps its bytes |
| REQ-004 AC-1 | `test-0000653-req-004-dispatch-text.sh` | verified | rule `dispatch-done-line` holds each term |
