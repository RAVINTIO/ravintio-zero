# Acceptance evidence - 0000748-advance-waits-for-pipeline

## Checks

- Full suite in a clean clone of `62f63f4f`: 608 feature suites and 19 regression suites passed, 0 failed.
- Baseline on `dfa13bbf`: 603 feature suites and 19 regression suites passed. `baseline-failures.mjs check` exits 0, and no suite fails on the base.
- After the docs edit pass, the suite reuse check exits 1, because two doc lines moved. The agent ran the 54 suites that read the changed docs, and all passed. CI runs the full suite on the PR head.
- Self-correct cycles: 0. Docs edit pass: 1 cycle, `prose-check.mjs` exit 0.
- Archetype gates: none installed.
- OS gap: local macos, CI ubuntu, windows.

## Security

- No critical or high finding. One medium and six low findings are open, filed as entry 0000802. See `plan/current/security-report.md`.

## Execution

- `pipeline-wait.mjs` passed a real run list of step 12 with exit 0. It exited 1 for a sha with no run and exited 2 for a bad sha.
- `id-collisions.mjs` exited 2 at a non-merge `HEAD`.
- `initiative-queue.mjs check --step 15` exited 0 with no item.
- Not verifiable: a real activation against a repo with the pipeline workflow. The suite uses a fake `gh`.

## Search evidence

- The agent found no missing program.
