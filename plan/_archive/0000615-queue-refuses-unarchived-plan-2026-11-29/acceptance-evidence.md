# Acceptance evidence - 0000615-queue-refuses-unarchived-plan

## Checks

- New suite `test-0000615-req-001-003-queue-refuses-unarchived.sh`: 21 passed, 0 failed.
- The 13 queue suites that run the queue on a fixture head: each passed after the fixture edit. Each of the 13 failed before it.
- 10 other suites that pin queue output or the edited text passed.
- The agent leaves the full suite to CI, as the chart decision for a run past the tool time limit directs. The new suite and two queue suites also passed in a clean clone of `HEAD`.
- Lint, typecheck, build, and archetype gates: none declared. The archetype gate script exits 0 with no gates installed.
- Self-correction cycles: 0.

## Security

- No critical or high finding. S-001 and S-002 are low and mitigated. See `plan/current/security-report.md`.

## Execution

- 7 acceptance criteria checked by running the queue against a bare remote and a fake `gh`. All 7 verified.
- 1 not-verifiable: a live GitHub merge. See `plan/current/verification-report.md`.

## Docs edit pass

- 1 changed doc, `docs/dependency-graph.md`. A fresh-context review made no change, in 1 cycle. `prose-check.mjs` exited 0.

## Deviations

- The queue prints the stop text without the `I-D Advance: Blocked:` prefix, because the driver adds it. The requirements and the roadmap standards say so.
- The fixture edits (U3) came after the check (U2).
