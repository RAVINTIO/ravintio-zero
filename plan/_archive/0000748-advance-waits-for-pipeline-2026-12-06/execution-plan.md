# Execution Plan - I-D Advance waits for the pipeline and fixes ids

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000748-advance-waits-for-pipeline
**Version:** 0.202.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-wait-verdict.md](requirements/req-001-wait-verdict.md) | The wait passes only on a finished pipeline |
| [req-002-wait-fails-closed.md](requirements/req-002-wait-fails-closed.md) | The wait never passes on a bad read |
| [req-003-callers-wait.md](requirements/req-003-callers-wait.md) | Activation and I-D Advance call the wait |
| [req-004-id-collisions-command.md](requirements/req-004-id-collisions-command.md) | `id-collisions.mjs` has a command line |
| [req-005-merge-rules.md](requirements/req-005-merge-rules.md) | The base merge rules name the id and index fixes |
| [req-006-renamed-title.md](requirements/req-006-renamed-title.md) | A renaming queue item carries the chart title |
| [req-007-bad-rename-item.md](requirements/req-007-bad-rename-item.md) | A bad rename item never passes |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | The wait returns soon after the last run | within one poll, default 15 seconds | The new suite runs with a 1-second poll |
| NFR-002 | Size | The initiative skill stays short | under 120 lines | `test-0000555-req-003-resume-finding.sh` |
| NFR-003 | Consistency | The two pack trees hold the same files | 0 differences | `sync-installed.mjs --check` |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature holds no data.

## Component Interactions

```mermaid
flowchart LR
    A[I-D Advance] -->|runs| B[pipeline-wait.mjs]
    C[initiative-activate.mjs] -->|runs| B
    B -->|reads| D[gh run list]
    A -->|runs after a base merge| E[id-collisions.mjs]
    A -->|runs before the PR| F[initiative-queue.mjs check]
```

## Pass signal paths

Activation and the step judge `pipeline-wait.mjs` by exit 0.

| Path | Exit | Result |
|------|------|--------|
| Every judged run finished with no failure | 0 | pass |
| A judged run failed | 1 | block |
| No run, an unfinished run, or a bad `gh` read until the limit | 1 | block |
| Bad usage, or `git` cannot read `HEAD` | 2 | block |
| `node` or the script is missing, or the script crashes | not 0 | block |

A step also judges `id-collisions.mjs` by exit 0. It exits 0 only after it read two merge refs. A usage or read error exits 2, and a crash exits non-zero.

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Skill-text budget and size cap | `test-0000555-req-003-resume-finding.sh` (initiative skill under 120 lines), `test-0000384-skill-text.sh`, `test-0000327-req-003-ship-skill-rules.sh`, `test-0000151-req-008-quiet-test-output.sh` | U-5 |
| Rule edit | `test-0000043-req-005-roadmap-advance.sh`, `test-0000248-req-001-plain-merge-command.sh`, `test-0000318-req-003-pr-number-before-squash.sh`, `test-0000352-req-002-004-standards-rules.sh`, `test-0000352-req-003-005-skill-rules.sh`, `test-0000354-req-002-006-text-rules.sh`, `test-0000444-req-001-003-queue-items.sh`, `test-0000452-req-001-archive-after-ci.sh`, `test-0000452-req-002-ready-needs-green.sh`, `test-0000483-req-002-step-reads-mergeability.sh`, `test-0000547-req-001-002-index-rebuild-rule.sh`, `test-0000657-req-004-ready-text.sh` | U-5 |
| Anchor edit | `test-0000205-req-004-initiative-skill.sh`, `test-0000318-req-001-002-coordinator-prs.sh` | U-5 |
| Output order | `test-0000444-req-001-003-queue-items.sh`, `test-0000474-req-002-queue-drain.sh` | U-3 |
| Output order | `test-0000399-req-001-activate.sh`, `test-0000619-req-001-activate-named-draft.sh`, `test-0000659-req-001-002-wait-and-block.sh` | U-4 |
| Output order | `test-0000464-req-001-002-queue-branches.sh`, `test-0000485-req-001-id-collisions.sh`, `test-0000623-req-001-seven-digit-adr.sh` | U-2 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000042-req-010-pack-wording-allowlist.sh`, `run-tests.sh`, `run-tests.ps1`, and the `src/ravintio-zero/tests/` copy | U-1 to U-5 |
| Pack content | `test-0000042-req-008-pack-prose.sh`, `test-0000171-req-006-pack-path-check.sh` | U-1, U-5 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-1 to U-5 |
| Diff reader | none found. No unit adds a diff reader. | U-2 |
| Backlog entry ids 0000670, 0000690, 0000693, 0000715, and 0000763 | none found | U-1 to U-5 |
| Living doc | `test-0000646-req-001-how-zero-works.sh` | U-6 |
| Fixture-pinned line | none found | U-5 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/scripts/pipeline-wait.mjs` and its mirror | new | U-1 |
| `src/ravintio-zero/scripts/id-collisions.mjs` and its mirror | 2869ec27 | U-2 |
| `src/ravintio-zero/scripts/initiative-queue.mjs` and its mirror | 495eb1bd | U-3 |
| `src/ravintio-zero/scripts/initiative-activate.mjs` and its mirror | 3b452aa3 | U-4 |
| `src/ravintio-zero/standards/roadmap-standards.md` and its mirror | 34ce4878 | U-5 |
| `src/ravintio-zero/skills/ravintio-ship/SKILL.md` and its mirror | 3de4c5c2 | U-5 |
| `src/ravintio-zero/skills/ravintio-initiative/SKILL.md` and its mirror | f41fe9fe | U-5 |
| `src/ravintio-zero/component.yml` and its mirror | dfa13bbf | U-6 |
| `docs/how-zero-works.md` | 1026a6dd | U-6 |
| `docs/component-registry.md` | 85db5455 | U-6 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-1 | none | both copies of `pipeline-wait.mjs` and of its suite | 1 | none | none |
| U-2 | none | both copies of `id-collisions.mjs` and of its suite | 1 | none | none |
| U-3 | none | both copies of `initiative-queue.mjs` and of its suite | 1 | none | none |
| U-4 | U-1 | both copies of `initiative-activate.mjs` and of its suite | 2 | none | none |
| U-5 | U-1, U-2, U-3 | both copies of the roadmap standards, the ship and initiative skills, and the text suite | 2 | none | none |
| U-6 | U-4, U-5 | both copies of `component.yml`, `docs/how-zero-works.md`, and other living docs | 3 | It describes the result of the other units | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | `gh run list` returns `headSha`, `workflowName`, and `databaseId` | The wait times out |

## Open Questions

None.
