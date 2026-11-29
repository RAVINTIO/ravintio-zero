# Execution Plan - Queue refuses a step PR with plan/current

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000615-queue-refuses-unarchived-plan
**Version:** 0.153.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

Functional requirements are split into individual files, one user story per file, at `plan/current/requirements/`.

| File | Requirement |
|------|------------|
| [req-001-refuse-plan-current.md](requirements/req-001-refuse-plan-current.md) | Stop when the PR head holds `plan/current/` |
| [req-002-require-archive-report.md](requirements/req-002-require-archive-report.md) | Stop when the head has no archived build report |
| [req-003-merge-clean-head.md](requirements/req-003-merge-clean-head.md) | Merge a head that passes both checks |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Safety | A refused run changes no ref and calls no merge | 0 `pr merge` calls and 0 new commits on a refused run | Test reads the fake `gh` log and the remote heads |
| NFR-002 | Security | Git runs with an argument array and no shell | 0 shell calls in the check | Test greps the new function for `shell` and `exec(` |

## API Summary

No API changes. The queue is a command line script.

## Data Model Summary

No data changes. The queue reads the PR head tree and writes nothing.

## Component Interactions

```mermaid
flowchart LR
    Q[merge-queue.mjs] -->|git fetch, git ls-tree| R[origin head ref]
    Q -->|gh pr merge, after both checks pass| G[GitHub]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U2, U4 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000042-req-008-pack-prose.sh` | U1 |
| Non-suite file | none found. The new file is a `test-*.sh` suite | U1 |
| Output order | `test-0000483-req-001-queue-stops-on-conflict.sh`, `test-0000454-req-001-queue-failure-recovery.sh`, `test-0000450-req-003-driver-queue-line.sh` read queue output lines | U2 |
| Queue fixture with no archive | `test-0000405-req-001`, `test-0000392-req-003`, `test-0000378-req-002-003`, `test-0000411-req-001`, `test-0000481-req-001`, `test-0000454-req-001`, `test-0000464-req-001-002`, `test-0000483-req-001`, `test-0000546-req-001`, `test-0000456-req-001`, `test-0000464-req-003`, `test-0000485-req-002`, `test-0000481-req-002` | U3a, U3b, U3c |
| Prose rewrite | `test-0000043-req-005-roadmap-advance.sh` greps the Advance text of the roadmap standards | U4 |
| Skill text budget | none found. No `SKILL.md` changes | none |
| Fixture-pinned line | none found in `ravintio-zero/tests/fixtures/` | none |
| Regression copies | none found in `ravintio-zero/tests/regression/` for these suites | none |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/scripts/merge-queue.mjs` | 1ef3b4ba | U2 |
| `src/ravintio-zero/scripts/merge-queue.mjs` | 1ef3b4ba | U2 |
| `ravintio-zero/standards/roadmap-standards.md` | 69600f83 | U4 |
| `src/ravintio-zero/standards/roadmap-standards.md` | 69600f83 | U4 |
| `docs/dependency-graph.md` | c45b1706 | U5 |
| `ravintio-zero/tests/test-0000615-req-001-003-queue-refuses-unarchived.sh` | new | U1 |
| `src/ravintio-zero/tests/test-0000615-req-001-003-queue-refuses-unarchived.sh` | new | U1 |
| `ravintio-zero/tests/test-0000405-req-001-short-base-merge-subject.sh` | 7fe394b1 | U3a |
| `ravintio-zero/tests/test-0000392-req-003-queue-waits-for-ci.sh` | 7fe394b1 | U3a |
| `ravintio-zero/tests/test-0000378-req-002-003-merge-queue.sh` | 7fe394b1 | U3a |
| `ravintio-zero/tests/test-0000411-req-001-queue-waits.sh` | 7fe394b1 | U3a |
| `ravintio-zero/tests/test-0000481-req-001-queue-regenerates.sh` | da687860 | U3b |
| `ravintio-zero/tests/test-0000481-req-002-renumber-then-regenerate.sh` | da687860 | U3b |
| `ravintio-zero/tests/test-0000454-req-001-queue-failure-recovery.sh` | 1557a82d | U3b |
| `ravintio-zero/tests/test-0000464-req-001-002-queue-branches.sh` | 46ae426b | U3b |
| `ravintio-zero/tests/test-0000464-req-003-dash-guard.sh` | 46080ca1 | U3c |
| `ravintio-zero/tests/test-0000483-req-001-queue-stops-on-conflict.sh` | 7ffeb7b6 | U3c |
| `ravintio-zero/tests/test-0000546-req-001-restore-written-files.sh` | 1ef3b4ba | U3c |
| `ravintio-zero/tests/test-0000456-req-001-queue-resolves.sh` | d9c3d62c | U3c |
| `ravintio-zero/tests/test-0000485-req-002-queue-renumbers.sh` | 46ae426b | U3c |

Each suite listed for `ravintio-zero/tests/` has the same file under `src/ravintio-zero/tests/` at the same commit.

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | ravintio-zero/tests/test-0000615-req-001-003-queue-refuses-unarchived.sh, src/ravintio-zero/tests/test-0000615-req-001-003-queue-refuses-unarchived.sh | 1 | none | none |
| U3a | none | ravintio-zero/tests/test-0000405-req-001-short-base-merge-subject.sh, src/ravintio-zero/tests/test-0000405-req-001-short-base-merge-subject.sh, ravintio-zero/tests/test-0000392-req-003-queue-waits-for-ci.sh, src/ravintio-zero/tests/test-0000392-req-003-queue-waits-for-ci.sh, ravintio-zero/tests/test-0000378-req-002-003-merge-queue.sh, src/ravintio-zero/tests/test-0000378-req-002-003-merge-queue.sh, ravintio-zero/tests/test-0000411-req-001-queue-waits.sh, src/ravintio-zero/tests/test-0000411-req-001-queue-waits.sh | 1 | none | none |
| U3b | none | ravintio-zero/tests/test-0000481-req-001-queue-regenerates.sh, src/ravintio-zero/tests/test-0000481-req-001-queue-regenerates.sh, ravintio-zero/tests/test-0000481-req-002-renumber-then-regenerate.sh, src/ravintio-zero/tests/test-0000481-req-002-renumber-then-regenerate.sh, ravintio-zero/tests/test-0000454-req-001-queue-failure-recovery.sh, src/ravintio-zero/tests/test-0000454-req-001-queue-failure-recovery.sh, ravintio-zero/tests/test-0000464-req-001-002-queue-branches.sh, src/ravintio-zero/tests/test-0000464-req-001-002-queue-branches.sh | 1 | none | none |
| U3c | none | ravintio-zero/tests/test-0000464-req-003-dash-guard.sh, src/ravintio-zero/tests/test-0000464-req-003-dash-guard.sh, ravintio-zero/tests/test-0000483-req-001-queue-stops-on-conflict.sh, src/ravintio-zero/tests/test-0000483-req-001-queue-stops-on-conflict.sh, ravintio-zero/tests/test-0000546-req-001-restore-written-files.sh, src/ravintio-zero/tests/test-0000546-req-001-restore-written-files.sh, ravintio-zero/tests/test-0000456-req-001-queue-resolves.sh, src/ravintio-zero/tests/test-0000456-req-001-queue-resolves.sh, ravintio-zero/tests/test-0000485-req-002-queue-renumbers.sh, src/ravintio-zero/tests/test-0000485-req-002-queue-renumbers.sh | 1 | none | none |
| U4 | none | ravintio-zero/standards/roadmap-standards.md, src/ravintio-zero/standards/roadmap-standards.md | 1 | none | none |
| U5 | none | docs/dependency-graph.md | 1 | none | none |
| U2 | U1, U3a, U3b, U3c | ravintio-zero/scripts/merge-queue.mjs, src/ravintio-zero/scripts/merge-queue.mjs | 2 | The check turns U1 green and breaks any suite that U3 has not fixed, so it runs after them | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | `cmdRun` fetches the head ref before the check. | The listing fails and the queue stops with a git error. |
| A-002 | The 13 listed suites are the only ones that run the queue on a fixture head. | A missed suite fails in the full run. P2 reruns every suite that names `merge-queue`. |

## Open Questions

None.

## Unit key

| Unit | Work |
|------|------|
| U1 | New test with three worlds |
| U2 | Head-tree check in `merge-queue.mjs` |
| U3a, U3b, U3c | Archive build report in the fixture step branches |
| U4 | Roadmap standards text |
| U5 | Living docs in `docs/` |
