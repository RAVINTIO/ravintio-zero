# Execution Plan - Ship order and one full suite run

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000747-ship-order-and-suite-reuse
**Version:** 0.195.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-adr-index-order.md](requirements/req-001-adr-index-order.md) | Ship indexes ADRs before its docs check |
| [req-002-live-run-proof.md](requirements/req-002-live-run-proof.md) | A live-run stop names a proof output |
| [req-003-suite-reuse.md](requirements/req-003-suite-reuse.md) | P3 reuses the P2 suite run for an unmoved tree |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | The reuse check is fast | under 5 seconds | The new suite runs it on a fixture repo |
| NFR-002 | Size | The skill text stays within its caps | 1720 lines in total or fewer | The cap suites count the lines |
| NFR-003 | Consistency | The two pack trees hold the same files | 0 differences | `sync-installed.mjs --check` |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature holds no data.

## Component Interactions

```mermaid
flowchart LR
    A[P2 implement] -->|runs| B[clean-clone-test.mjs]
    B -->|writes| C[suite output]
    D[P3 validate] -->|checks| E[suite-reuse.mjs]
    E -->|reads| C
```

## Pass signal paths

P3 judges `suite-reuse.mjs` by exit 0.

| Path | Exit | Result |
|------|------|--------|
| Every condition of REQ-003 AC-2 holds | 0 | pass |
| A condition fails, the file is unreadable, or `git` fails | 1 | run the suite |
| Bad usage | 2 | run the suite |
| `node` or the script is missing, or the script crashes | not 0 | run the suite |

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Skill-text budget | `test-0000031-req-003-five-phases.sh`, `test-0000327-req-003-ship-skill-rules.sh`, `test-0000359-req-001-no-tree-git-under-subagents.sh`, `test-0000384-skill-text.sh`, `test-0000391-req-008-standard-text.sh`, `test-0000519-req-002-p2-docs-timing.sh`, `test-0000151-req-008-quiet-test-output.sh` | U-1, U-2 |
| Size cap | `test-0000390-req-004-docs-edit-pass.sh`, `test-0000635-req-002-p3-commit-rule.sh`, `test-0000353-req-005-006-delivery-and-ship.sh` | U-1, U-2 |
| Backlog entry ids 0000723, 0000729, and 0000730 | none found | U-1, U-2 |
| Anchor edit and renumbered list | `test-0000384-skill-text.sh`, `test-0000025-req-002-ship-agent-p7-git-add.sh`, `test-0000172-req-003-phase-timing.sh`, `test-0000452-req-001-archive-after-ci.sh`, `test-0000519-req-001-ship-removal-command.sh`, `test-0000636-req-001-literal-add-paths.sh`, `test-0000644-req-006-skill-rules.sh` | U-1 |
| Prose rewrite | `test-0000385-req-001-affected-tests.sh`, `test-0000385-req-002-baseline-failures.sh`, `test-0000385-req-003-clean-clone.sh`, `test-0000519-req-002-p2-docs-timing.sh`, `test-0000626-req-002-clean-clone-timeout.sh`, `test-0000634-req-002-phase-text.sh` | U-2 |
| Output order | `test-0000385-req-003-clean-clone.sh` reads the last stdout line, so the exit line goes to stderr. `test-0000626-req-002-clean-clone-timeout.sh` | U-2 |
| Diff reader | The new suite holds an add world, a rename world, and a delete world | U-2 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000042-req-010-pack-wording-allowlist.sh`, `run-tests.sh`, `run-tests.ps1`, and the `src/ravintio-zero/tests/` copy | U-1, U-2 |
| Pack content | `test-0000042-req-010-pack-wording-allowlist.sh`, `test-0000042-req-008-pack-prose.sh`, `test-0000171-req-006-pack-path-check.sh` | U-2 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-1, U-2 |
| Living doc | `test-0000646-req-001-how-zero-works.sh` | U-3 |
| Fixture-pinned line | none found | U-1, U-2 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/skills/ravintio-ship/SKILL.md` | 85db5455 | U-1 |
| `ravintio-zero/skills/ravintio-ship/SKILL.md` | 85db5455 | U-1 |
| `src/ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | 9528b0b7 | U-1, U-2 |
| `ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | 9528b0b7 | U-1, U-2 |
| `src/ravintio-zero/skills/ravintio-implement/SKILL.md` | 6ed8e21c | U-2 |
| `ravintio-zero/skills/ravintio-implement/SKILL.md` | 6ed8e21c | U-2 |
| `src/ravintio-zero/scripts/clean-clone-test.mjs` | c269f565 | U-2 |
| `ravintio-zero/scripts/clean-clone-test.mjs` | c269f565 | U-2 |
| `src/ravintio-zero/scripts/suite-reuse.mjs` | new | U-2 |
| `ravintio-zero/scripts/suite-reuse.mjs` | new | U-2 |
| `src/ravintio-zero/component.yml` | 09b69a00 | U-2 |
| `ravintio-zero/component.yml` | 09b69a00 | U-2 |
| `src/ravintio-zero/tests/test-0000747-req-001-002-ship-and-live-run-text.sh` | new | U-1 |
| `ravintio-zero/tests/test-0000747-req-001-002-ship-and-live-run-text.sh` | new | U-1 |
| `src/ravintio-zero/tests/test-0000747-req-003-suite-reuse.sh` | new | U-2 |
| `ravintio-zero/tests/test-0000747-req-003-suite-reuse.sh` | new | U-2 |
| `docs/how-zero-works.md` | 09b69a00 | U-3 |

## Concurrency plan

U-1 covers REQ-001 and REQ-002, because both apply agreed text and share one suite.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-1 | none | both copies of the ship and validate skills, both copies of the first new suite | 1 | U-2 edits the validate skill too | none |
| U-2 | U-1 | both copies of the validate and implement skills, both scripts, `component.yml`, and the second new suite | 2 | It shares the validate skill with U-1 | none |
| U-3 | U-2 | `docs/how-zero-works.md` | 3 | It describes the result of U-1 and U-2 | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | No suite result depends on files under `plan/current/` | P3 reuses a stale result, and CI catches it |

## Open Questions

None.
