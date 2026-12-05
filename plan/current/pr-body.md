## Summary

- The late reply case of `test-0000320-req-004-final-reply-prefix.sh` holds no sleep and no background writer.
- A Node preload in the hook process appends the reply after the first transcript read.
- A new control case sends no reply and expects the hook to stop after 5 reads.
- Backlog entry 0000718.

## Key decisions

- The preload orders the write by the first read, so no timing value decides the result.
- The hook does not change.

## Validation

- A clean-clone run of the final tree passed 598 feature suites and 19 regression suites.
- 20 runs of the suite in a row passed under a parallel load.
- With the late reply removed, the suite failed 3 assertions in 7 seconds.

## Test plan

- CI runs both pack trees.

## Acceptance evidence

### Checks

- Baseline on the base commit and both full runs: 598 feature suites and 19 regression suites passed, 0 failed.
- The prose check, the pack format checks, and the archetype gates passed.
- Self-correction cycles: 0.

### Security

No critical, high, medium, or low finding. The review holds one informational finding on the test preload, with status mitigated.

### Execution evidence

- The late reply case records 2 hook reads. The case with no reply records 5.
- The load check ran on macOS only.

### Deviations

- The `gate-write` hook rejected a scratch verification script under the step temp folder. The agent wrote no script. It ran the load check as an inline loop, and it ran the removal check by a temporary edit inside a declared path.
