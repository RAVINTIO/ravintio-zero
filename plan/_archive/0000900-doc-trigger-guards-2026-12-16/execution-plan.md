# Execution Plan - Doc trigger guards

**Feature:** 0000900-doc-trigger-guards
**Version:** 0.228.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-ship-reads-committed-manifests.md](requirements/req-001-ship-reads-committed-manifests.md) | Ship reads committed manifests |
| [req-002-globs-match-line-breaks.md](requirements/req-002-globs-match-line-breaks.md) | Globs match names with line breaks |
| [req-003-ready-claim-pr-number.md](requirements/req-003-ready-claim-pr-number.md) | Ready claim names the confirmed PR |
| [req-004-ready-claim-text-forms.md](requirements/req-004-ready-claim-text-forms.md) | Ready claim text forms |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Security | A file name adds no output line to `ship` | 0 added lines | REQ-002 AC-3 |

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Backlog entry id | none found | U1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1 |
| Hook change | `test-0000749-req-001-ready-claim-check.sh`, read only | U3 |
| Output order | `test-0000644-req-004-ship-checks.mjs`, `test-0000750-req-001-003-weakened-manifest.mjs`, read only | U1 |
| Living doc edit | `test-0000616-req-001-002-living-docs.sh`, `test-0000644-req-007-existing-docs-pass.sh`, `test-0000842-req-006-overview.sh`, read only | U4 |
| New test file | `test-0000164-req-008` style test, `run-tests.sh`, `test-0000314-req-003-suite-keeps-step-logs.sh`, read only | U1, U3 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/scripts/docs-check.mjs` | 121914c1 | U1, U2 |
| `src/ravintio-zero/hooks/enforcement/docs-rules.mjs` | 5c7f9186 | U2 |
| `src/ravintio-zero/hooks/enforcement/check-reply-writing.mjs` | 1dc75d34 | U3 |
| `src/ravintio-zero/standards/hook-enforcement.md` | e5cdda2c | U4 |
| `docs/architecture-overview.md` | c3e164ac | U4 |
| `docs/dependency-graph.md` | 5c7f9186 | U4 |
| `test-0000900-req-001-002-ship-committed-manifests.mjs` | new | U1, U2 |
| `test-0000900-req-003-004-ready-pr-number.sh` | new | U3 |

## Concurrency plan

Each pack file and new suite has a copy under `ravintio-zero/`, which the same unit writes.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 REQ-001 | none | `docs-check.mjs`, the ship suite | 1 | the next unit edits the same files | none |
| U2 REQ-002 | U1 REQ-001 | `docs-check.mjs`, `docs-rules.mjs`, the ship suite | 2 | shares files with the first unit | none |
| U3 REQ-003 and REQ-004 | none | `check-reply-writing.mjs`, the ready suite | 3 | runs inline after the second unit | none |
| U4 living docs | U1 REQ-001, U2 REQ-002, U3 REQ-003 and REQ-004 | `docs/architecture-overview.md`, `docs/dependency-graph.md`, `hook-enforcement.md` | 4 | describes the built code | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A Ready status line names only the step's own PR | The hook blocks a correct reply until the line changes |

## Open Questions

None.
