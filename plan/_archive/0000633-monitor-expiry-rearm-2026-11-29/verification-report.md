# Verification Report - 0000633-monitor-expiry-rearm

## What ran

The agent ran `ravintio-zero/tests/test-0000633-req-001-monitor-expiry-rearm.sh`. It read each rule from both skill trees with `grep -n` and compared the trees with `diff -r src/ravintio-zero ravintio-zero`. The agent ran no Monitor, because the change is skill text.

## Criteria

| Criterion | Method | Outcome | Observation |
|-----------|--------|---------|-------------|
| AC-1 Baseline rule names the expiry | Test run, then `grep -n` on the P0 start actions | verified | The suite passes 4 of 4. Lines 21 and 22 of the reference hold the background command wait and the 10-minute expiry with re-arm. |
| AC-2 Validate rule names the expiry | Test run, then `grep -n` on the validate skill | verified | Lines 155 and 156 of `SKILL.md` hold the same two sub-bullets. |
| AC-3 Existing text kept | `test-0000557-req-001`, `test-0000626-req-001`, and `test-0000151-req-011` | verified | Each suite reports 0 failures. `diff -r` on the two trees prints nothing. |

## Notes

- The agent could not observe a live Monitor expiry. The 10-minute limit comes from backlog entry 0000591 and the 0000557 build log. Risk A-001 records the assumption.
- The two suite wait rules now describe the wait that the agent used for the P0 baseline in this run.
