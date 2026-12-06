---
title: "Execution Plan - Restart merge"
summary: "Two units: the driver merge with its suites, then the docs."
status: "active"
version: "0.1.0"
---
# Execution Plan - Restart merge

**Feature:** 0000740-restart-merges-initiative-tip
**Version:** 0.207.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-merge-tip-into-restart.md](requirements/req-001-merge-tip-into-restart.md) | merge the tip into a restarted worktree |
| [req-002-shared-files-and-ids.md](requirements/req-002-shared-files-and-ids.md) | resolve shared files and renumber ids |
| [req-003-conflict-stops-the-step.md](requirements/req-003-conflict-stops-the-step.md) | a conflict outside the shared files stops the step |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | The merge adds little time to a restart | Under 5 seconds on a fixture repo | The suite run time |
| NFR-002 | Security | No file text reaches a shell, and every call takes an argument array | 0 cases | Review at P3 |

## Pass signal paths

The driver judges `coordinator-merge.mjs` by its exit code. It runs the script with Node and no launcher.

| Path | Result | Criterion |
|------|--------|-----------|
| Exit 0 | merged, then the id check runs | REQ-001 AC-1 |
| Exit 1 on a conflict outside the shared files | stop | REQ-003 AC-1 |
| Missing script, which makes Node exit 1 | stop | REQ-003 AC-3 |
| Signal or spawn error | stop | REQ-003 AC-3 |

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, and the same suite under `src/ravintio-zero/tests/` | U1 |
| Output order: the new `Merged:` line | `test-0000622-req-001-refresh-stale-worktree.sh`, which pins that a worktree with own commits stays, so U1 updates it with a `Pin update:` line | U1 |
| Rule edit: `driver-refresh-worktree` | none found for `assert_rule driver-refresh-worktree` | U2 |
| Anchor edit | none found for byte caps on `roadmap-standards.md` | U2 |
| Backlog entry id: 0000688 | none found | U1 |
| Prose rewrite | none found for the changed sentences | U2 |

## Branch-point reads

The base is `initiative/0000733-high-and-medium-backlog` at 0be6828f. Pack paths name both trees.

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/scripts/initiative-run.mjs` | 2c6ceb21 | U1 |
| `src/ravintio-zero/tests/test-0000622-req-001-refresh-stale-worktree.sh` | 8af057ae | U1 |
| `src/ravintio-zero/tests/test-0000740-req-001-restart-merge.sh` | new | U1 |
| `src/ravintio-zero/standards/roadmap-standards.md` | 03920d17 | U2 |
| `docs/architecture-overview.md` | 0be6828f | U2 |
| `docs/dependency-graph.md` | 0be6828f | U2 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | `src/ravintio-zero/scripts/initiative-run.mjs`, `ravintio-zero/scripts/initiative-run.mjs`, `src/ravintio-zero/tests/test-0000622-req-001-refresh-stale-worktree.sh`, `ravintio-zero/tests/test-0000622-req-001-refresh-stale-worktree.sh`, `src/ravintio-zero/tests/test-0000740-req-001-restart-merge.sh`, `ravintio-zero/tests/test-0000740-req-001-restart-merge.sh` | 1 | One function holds all three requirements | none |
| U2 | U1 | `src/ravintio-zero/standards/roadmap-standards.md`, `ravintio-zero/standards/roadmap-standards.md`, `docs/architecture-overview.md`, `docs/dependency-graph.md` | 2 | The docs describe the built merge | none |

The living docs unit is U2.

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | `coordinator-merge.mjs` aborts its merge on a conflict outside the shared files | The worktree keeps a merge in progress, and the driver still stops |

## Open Questions

None.
