# Execution Plan - Ids stay unique during a run

> Every requirement traces to a user story in the brief.

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000883-ids-stay-unique-during-a-run
**Version:** 0.213.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

Functional requirements sit in `plan/current/requirements/`, one user story per file.

| File | Requirement |
|------|------------|
| [req-001-sibling-counters.md](requirements/req-001-sibling-counters.md) | Reservation reads sibling counters |
| [req-002-slug-filing-check.md](requirements/req-002-slug-filing-check.md) | Filing check refuses an open slug |
| [req-003-shared-branch-module.md](requirements/req-003-shared-branch-module.md) | The two id scripts share one branch read |
| [req-004-renumber-reread-and-report.md](requirements/req-004-renumber-reread-and-report.md) | The renumber helper rereads and reports |
| [req-005-fetch-and-output-safety.md](requirements/req-005-fetch-and-output-safety.md) | Fetch and output safety in the id scripts |
| [req-006-id-collisions-hardening.md](requirements/req-006-id-collisions-hardening.md) | id-collisions.mjs rewrites less and fails clearly |
| [req-007-wait-and-activate-reads.md](requirements/req-007-wait-and-activate-reads.md) | The workflow file read and the poll |
| [req-008-queue-base-value.md](requirements/req-008-queue-base-value.md) | initiative-queue.mjs refuses a flag as the base |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Maintainability | The skills keep headroom under the cap. | At most 1720 lines in total | `cat ravintio-zero/skills/*/SKILL.md \| wc -l` |
| NFR-002 | Security | Each fix refuses more input and never less. | Zero widened guards | The suites of REQ-001 to REQ-008 |
| NFR-003 | Compatibility | A repo with one worktree and no chart keeps its output. | Zero changed output lines | The suites 0000199 and 0000738 |

## API Summary

None. The feature has no endpoint.

## Data Model Summary

None. The feature adds no stored entity.

## Component Interactions

```mermaid
flowchart LR
    RI[reserve-id.mjs] -->|imports| IB[initiative-branch.mjs]
    BU[backlog-uncommitted.mjs] -->|imports| IB
    SC[backlog-slug-check.mjs] -->|imports| IB
    FB[ravintio-file-backlog skill] -->|runs| SC
    FB -->|runs| RI
    RI -->|reads| WT[sibling worktree counters]
```

## Test impact

The scan covers the causes that this run triggers. Each cause names the greps that found its tests.

| Cause | Test | Unit |
|-------|------|------|
| Backlog entry id (0000867, 0000811, 0000775, 0000777) | none found. The ids in the park suites are test data. | u-living-docs |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | each unit that edits a pack file |
| Skill-text budget | `test-0000384-skill-text.sh`, `test-0000743-req-001-002-p2-checks.sh`, `test-0000245-req-003-004-repo-skills-and-size-cap.sh`, `test-0000151-req-008-quiet-test-output.sh`, `test-0000877-req-001-003-skill-references.sh` | u-slug-check |
| Rule edit (`orc-fb-collisions`) | `test-0000164-req-005-file-backlog-skill.sh`, `test-0000199-req-001-003-reserve-ids-from-counter.sh` | u-slug-check |
| Scripts under edit | `test-0000738-req-001-002-reserve-above-base.sh`, `test-0000199-req-001-003-reserve-ids-from-counter.sh`, `test-0000352-req-001-reserve-id-refusal.sh`, `test-0000247-req-002-commit-id-reservations.sh` | u-sibling-counters |
| Scripts under edit | `test-0000739-req-001-002-uncommitted-entries.sh` | u-shared-module, u-renumber-safety, u-fetch-output |
| Scripts under edit | `test-0000485-req-001-id-collisions.sh`, `test-0000485-req-002-queue-renumbers.sh`, `test-0000748-req-004-id-collisions-command.sh`, `test-0000464-req-001-002-queue-branches.sh`, `test-0000623-req-001-seven-digit-adr.sh` | u-collisions |
| Scripts under edit | `test-0000748-req-001-002-pipeline-wait.sh`, `test-0000748-req-003-activate-wait.sh`, `test-0000840-req-006-wait-exits-on-conflict.sh`, `test-0000659-req-001-002-wait-and-block.sh`, `test-0000399-req-001-activate.sh` | u-wait-activate |
| Scripts under edit | `test-0000444-req-001-003-queue-items.sh`, `test-0000748-req-006-007-rename-title.sh`, `test-0000641-req-001-002-readers.sh` | u-queue-base |
| New test file | `test-0000164-req-008` style tests, `run-tests.sh`, `run-tests.ps1`, and the copy under `src/ravintio-zero/tests/` | each unit that adds a suite |
| New pack content | `test-0000042-req-010-pack-wording-allowlist.sh` and the repo-wide wording tests | u-shared-module, u-slug-check |
| Output order | `test-0000739-req-001-002-uncommitted-entries.sh` reads preview lines | u-renumber-safety |

Free lines under the cap: 156 of 1720 at the branch point, from `cat ravintio-zero/skills/*/SKILL.md | wc -l`. The skill edit adds at most 3 lines.

## Branch-point reads

The reads come from `origin/initiative/0000876-full-open-backlog` after `git fetch origin` on 2026-12-13.

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/scripts/reserve-id.mjs` | c22209e2 | u-shared-module, u-sibling-counters, u-fetch-output |
| `src/ravintio-zero/scripts/backlog-uncommitted.mjs` | 105dadc2 | u-shared-module, u-renumber-safety, u-fetch-output |
| `src/ravintio-zero/scripts/id-collisions.mjs` | 92c7b643 | u-collisions |
| `src/ravintio-zero/scripts/pipeline-wait.mjs` | 34d70039 | u-wait-activate |
| `src/ravintio-zero/scripts/initiative-activate.mjs` | 92c7b643 | u-wait-activate |
| `src/ravintio-zero/scripts/initiative-queue.mjs` | 92c7b643 | u-queue-base |
| `src/ravintio-zero/skills/ravintio-file-backlog/SKILL.md` | bba6bd0f | u-slug-check |
| `src/ravintio-zero/scripts/initiative-branch.mjs` | new | u-shared-module |
| `src/ravintio-zero/scripts/backlog-slug-check.mjs` | new | u-slug-check |

## Concurrency plan

Units in one batch run at the same time. Each unit mirrors its pack edits from `src/ravintio-zero/` to `ravintio-zero/` and runs `sync-installed.mjs` for `.claude/skills/`. One agent builds the units inline, in order. Several units edit the same script, so no two share a batch.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| u-shared-module | none | `initiative-branch.mjs`, `reserve-id.mjs`, `backlog-uncommitted.mjs`, and `test-0000883-req-003-shared-branch-module.sh` | 1 | Later units import the module. | none |
| u-sibling-counters | u-shared-module | `reserve-id.mjs` and `test-0000883-req-001-sibling-counters.sh` | 2 | It edits a file that batch 1 edits. | none |
| u-slug-check | u-shared-module, u-sibling-counters | `backlog-slug-check.mjs`, `ravintio-file-backlog/SKILL.md`, and `test-0000883-req-002-slug-filing-check.sh` | 3 | It imports the module and sits beside the reserve step. | none |
| u-renumber-safety | u-shared-module | `backlog-uncommitted.mjs` and `test-0000883-req-004-renumber-reread-and-report.sh` | 4 | It edits a file that batch 1 edits. | none |
| u-fetch-output | u-renumber-safety, u-sibling-counters | `reserve-id.mjs`, `backlog-uncommitted.mjs`, and `test-0000883-req-005-fetch-and-output-safety.sh` | 5 | It edits files that batches 2 and 4 edit. | none |
| u-collisions | none | `id-collisions.mjs` and `test-0000883-req-006-id-collisions-hardening.sh` | 6 | One agent builds the units in order. | none |
| u-wait-activate | none | `pipeline-wait.mjs`, `initiative-activate.mjs`, and `test-0000883-req-007-wait-and-activate-reads.sh` | 7 | One agent builds the units in order. | none |
| u-queue-base | none | `initiative-queue.mjs` and `test-0000883-req-008-queue-base-value.sh` | 8 | One agent builds the units in order. | none |
| u-pins | u-shared-module, u-slug-check, u-collisions, u-wait-activate, u-queue-base | each suite under both test trees that pins changed text | 9 | The pins name text that earlier units change. | none |
| u-living-docs | u-pins | `docs/architecture-overview.md` and `docs/decisions-index.md` | 10 | The pass reads the final layout. | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | `git worktree list --porcelain` works on every supported Git version. | The sibling read finds none and keeps the local counter. |
| A-002 | Markdown files hold every PR line that needs the renumber. | A renumber misses a reference in another file type. |

## Open Questions

None.
