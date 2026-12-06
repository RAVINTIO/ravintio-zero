## Summary

- New `pipeline-wait.mjs` waits for the pipeline run of the PR head. I-D Advance and `initiative-activate.mjs` call it before `ready` or the merge.
- `id-collisions.mjs` has a command line, and the base merge rules name it. A new rule says to regenerate a conflicted backlog index.
- A queue item that renames a step carries a `**Chart title:**` line, and `initiative-queue.mjs check` blocks until the chart row holds it.

## Key decisions

- ADR 0390 records the wait. It judges the newest run of each workflow for the head and requires the pipeline workflow when the repo holds it.
- Entry 0000763 joined the four chart entries, because entry 0000693 needs the command line.
- The merge queue and the driver still judge only the listed checks. Entry 0000812 holds that follow-up.

## Validation

- The full suite in a clean clone passed 608 feature suites and 19 regression suites.
- The security review found no critical or high finding. Entry 0000811 holds one medium and six low findings.

## Test plan

- [ ] CI runs the full suite on this head.
- [ ] The first real activation after delivery runs the pipeline wait.

## Acceptance evidence

### Checks

- Full suite in a clean clone of `62f63f4f`: 608 feature suites and 19 regression suites passed, 0 failed.
- Baseline on `dfa13bbf`: 603 feature suites and 19 regression suites passed. `baseline-failures.mjs check` exits 0, and no suite fails on the base.
- After the docs edit pass, the suite reuse check exits 1, because two doc lines moved. The agent ran the 54 suites that read the changed docs, and all passed. CI runs the full suite on the PR head.
- Self-correct cycles: 0. Docs edit pass: 1 cycle, `prose-check.mjs` exit 0.
- Archetype gates: none installed.
- OS gap: local macos, CI ubuntu, windows.

### Security

- No critical or high finding. One medium and six low findings are open, filed as entry 0000811. See `plan/current/security-report.md`.

### Execution

- `pipeline-wait.mjs` passed a real run list of step 12 with exit 0. It exited 1 for a sha with no run and exited 2 for a bad sha.
- `id-collisions.mjs` exited 2 at a non-merge `HEAD`.
- `initiative-queue.mjs check --step 15` exited 0 with no item.
- Not verifiable: a real activation against a repo with the pipeline workflow. The suite uses a fake `gh`.

### Search evidence

- The agent found no missing program.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 432 (run 47604538106) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

Retrospective: `plan/retrospectives/0000748-advance-waits-for-pipeline-2026-12-06.md`
