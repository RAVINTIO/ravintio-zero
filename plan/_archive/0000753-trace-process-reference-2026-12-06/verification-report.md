---
title: "Verification report - 0000753-trace-process-reference"
summary: "What the agent ran and observed for each acceptance criterion."
---
# Verification report - 0000753-trace-process-reference

## Method

The agent ran `node ravintio-zero/tests/helpers/process-trace.mjs check` against the real doc, pack, and trace. It then ran the same command against a scratch copy of the pack with one change.

## Criteria

| Criterion | Method | Outcome | Observation |
|-----------|--------|---------|-------------|
| REQ-001 AC-1: every step has a row | Run `check` on the real doc | verified | Output `process-trace: ok (59 steps)`, exit 0. The trace file holds 59 rows. |
| REQ-001 AC-2: every row names a live anchor | Same run | verified | The check exits 0, so each anchor resolves to one rule. |
| REQ-002 AC-1: a bad anchor fails | Rename `orc-one-route` in a scratch pack | verified | Output `run step 1: anchor orc-one-route not found`, exit 1. |
| REQ-002 AC-2: a changed rule or step fails | Fixture worlds in `test-0000753-req-001-trace-process-reference.sh` | verified | The suite passes and asserts `rule changed` and `step changed`. |
| REQ-002 AC-3: a step with no row fails | Fixture worlds in the same suite | verified | The suite asserts `not in the trace` and `trace row has no doc step`. |
| REQ-003 AC-1: no step lacks an anchor | Run `check` on the real doc | verified | Exit 0 with 59 steps. |
| REQ-003 AC-2: the trees match | Run `sync-installed.mjs --check` | verified | Exit 0. |

## Notes

- Ten anchors are new. An eleventh, `rm-delivery-retro`, cut the rule text of `rm-delivery-steps` and failed two suites, so the agent removed it. Steps 23 and 24 of the initiative list share `rm-delivery-steps`.
- Doc step 21 of the initiative list names a stop line that a step removes. Rule `driver-stop-stays-live` supports it, so no step left the doc.
