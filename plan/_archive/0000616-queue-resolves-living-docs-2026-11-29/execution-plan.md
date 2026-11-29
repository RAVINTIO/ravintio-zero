# Execution Plan - Queue resolves living doc conflicts

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000616-queue-resolves-living-docs
**Version:** 0.163.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| none | plan | No capability skill applies. |

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-registry-and-graph.md](requirements/req-001-registry-and-graph.md) | The queue resolves conflicts in the registry and the graph. |
| [req-002-component-docs.md](requirements/req-002-component-docs.md) | The queue resolves conflicts in a component doc. |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Security | The resolver stops on a hunk that is not a `Last updated:` line or added rows. | 0 hunks of another kind resolved | A test that edits one prose line on both sides |
| NFR-002 | Maintainability | Both pack trees hold the same resolver. | 0 differences | `diff -r` of the two script files |

## API Summary

None. The step changes no endpoint.

## Data Model Summary

None. The step changes no data.

## Component Interactions

```mermaid
flowchart LR
    A[merge-queue.mjs] -->|resolveSharedConflicts| B[shared-files.mjs]
    B -->|git merge-file| C[git]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Backlog entry id 0000598 | none found | U1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh` | U1 |
| Prose rewrite of the allowlist text | `test-0000042-req-008-pack-prose.sh`, `test-0000042-req-010-pack-wording-allowlist.sh` | U2 |
| Allowlist edit | `test-0000456-req-001-shared-files.sh`, `test-0000456-req-001-queue-resolves.sh`, `test-0000456-req-002-overlap-check.sh`, `test-0000481-req-001-regenerate.sh` | U1 |
| Reference file edit | none found | U2 |
| Fixture-pinned line | none found | U2 |

Each listed test also exists in `src/ravintio-zero/tests/` where the grep found it. No `ravintio-zero/tests/regression/` file shares a name with a test above, except `test-0000042-req-010-pack-wording-allowlist.sh`.

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/scripts/shared-files.mjs` | 05a50fc2 | U1 |
| `ravintio-zero/scripts/shared-files.mjs` | 05a50fc2 | U1 |
| `ravintio-zero/tests/test-0000616-req-001-002-living-docs.sh` | new | U1 |
| `src/ravintio-zero/tests/test-0000616-req-001-002-living-docs.sh` | new | U1 |
| `src/ravintio-zero/standards/roadmap-standards.md` | 8ba34c86 | U2 |
| `ravintio-zero/standards/roadmap-standards.md` | 8ba34c86 | U2 |
| `docs/architecture-overview.md` | cf770ef2 | U2 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | `src/ravintio-zero/scripts/shared-files.mjs`, `ravintio-zero/scripts/shared-files.mjs`, the new test in both trees | 1 | none | none |
| U2 | none | `src/ravintio-zero/standards/roadmap-standards.md`, `ravintio-zero/standards/roadmap-standards.md`, `docs/architecture-overview.md` | 1 | none | none |

U2 is the living docs unit.

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Component doc conflicts are `Last updated:` lines or added rows. | The queue stops, as it does today. |

## Open Questions

None.
