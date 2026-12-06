## Summary

- New `pipeline-wait.mjs` waits for the pipeline run of the PR head. I-D Advance and `initiative-activate.mjs` call it before `ready` or the merge.
- `id-collisions.mjs` has a command line, and the base merge rules name it. A new rule says to regenerate a conflicted backlog index.
- A queue item that renames a step carries a `**Chart title:**` line, and `initiative-queue.mjs check` blocks until the chart row holds it.

## Key decisions

- ADR 0390 records the wait. It judges the newest run of each workflow for the head and requires the pipeline workflow when the repo holds it.
- Entry 0000763 joined the four chart entries, because entry 0000693 needs the command line.
- The merge queue and the driver still judge only the listed checks. Entry 0000803 holds that follow-up.

## Validation

- The full suite in a clean clone passed 608 feature suites and 19 regression suites.
- The security review found no critical or high finding. Entry 0000802 holds one medium and six low findings.

## Test plan

- [ ] CI runs the full suite on this head.
- [ ] The first real activation after delivery runs the pipeline wait.
