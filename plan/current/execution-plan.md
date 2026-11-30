# Execution Plan - Skill evaluation suite

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000642-skill-evaluation-suite
**Version:** 0.183.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| none | plan | No capability skill applies |

## Functional Requirements Directory

Functional requirements sit at `plan/current/requirements/`, one user story per file.

| File | Requirement |
|------|------------|
| [req-001-runner-and-score.md](requirements/req-001-runner-and-score.md) | The runner drives each brief and prints a score per brief |
| [req-002-local-only-guard.md](requirements/req-002-local-only-guard.md) | The runner refuses in CI and without `--yes` |
| [req-003-fixed-briefs.md](requirements/req-003-fixed-briefs.md) | Three fixed briefs with the required parts |
| [req-004-score-standard.md](requirements/req-004-score-standard.md) | A standard and the living docs describe the suite |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Cost | Model calls in CI | 0 | Test that the runner exits 2 with `CI` in the environment |
| NFR-002 | Cost | Model calls without confirmation | 0 | Test that the runner exits 2 with no `--yes` |

## API Summary

None. The feature adds no endpoint.

## Data Model Summary

| Entity | Owner Component | Key Fields | Relationships |
|--------|----------------|------------|--------------|
| Evaluation output folder | ravintio-zero | one clone and one result per brief | none |

## Component Interactions

```mermaid
flowchart LR
    A[eval-run.mjs] -->|clones and runs| B[claude -p]
    A -->|scores the run folder| C[workflow-metrics.mjs]
    A -->|reads| D[evals/briefs]
```

## Test impact

<!-- rule: piv-template-test-impact-table -->
| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1, U2, U3, U4 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh` style test, `run-tests.sh`, and a copy of each new suite under `src/ravintio-zero/tests/` | U1, U2, U3 |
| Pack content | `test-0000042-req-010-pack-wording-allowlist.sh`, `test-0000042-req-008-pack-prose.sh` | U2, U3 |
| Prose rewrite | `test-0000204-req-003-living-docs.sh`, `test-0000205-req-005-living-docs-and-counts.sh`, `test-0000616-req-001-002-living-docs.sh` | U4 |
| Backlog entry id 0000174 | `test-0000189-req-008-open-backlog-entries.sh` | U4 |
| Output order | none found | U1 |
| Fixture-pinned line | none found | U4 |
| Reference file edit | none found | U4 |
| Anchor edit | none found | U3 |

Each listed test has no same-name file in `ravintio-zero/tests/regression/`.

## Branch-point reads

Base branch: `origin/initiative/0000613-full-backlog`.

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/scripts/eval-run.mjs` | new | U1 |
| `src/ravintio-zero/scripts/eval-run.mjs` | new | U1 |
| `ravintio-zero/scripts/eval-briefs/01-slugify.md` | new | U2 |
| `src/ravintio-zero/scripts/eval-briefs/01-slugify.md` | new | U2 |
| `ravintio-zero/standards/skill-evaluation-standards.md` | new | U3 |
| `src/ravintio-zero/standards/skill-evaluation-standards.md` | new | U3 |
| `ravintio-zero/component.yml` | 799206f8 | U4 |
| `src/ravintio-zero/component.yml` | 799206f8 | U4 |
| `docs/architecture-overview.md` | 48e4ec83 | U4 |
| `docs/decisions-index.md` | 799206f8 | U4 |
| `docs/dependency-graph.md` | 8ba34c86 | U4 |
| `docs/adr/0372-local-skill-evaluation-suite.md` | new | U4 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | `ravintio-zero/scripts/eval-run.mjs`, `src/ravintio-zero/scripts/eval-run.mjs`, new suite `test-0000642-req-001-002-runner.sh` in both trees | 1 | none | none |
| U2 | none | the three brief files in `ravintio-zero/scripts/eval-briefs/` and `src/ravintio-zero/scripts/eval-briefs/`, new suite `test-0000642-req-003-fixed-briefs.sh` in both trees | 1 | none | none |
| U3 | none | `ravintio-zero/standards/skill-evaluation-standards.md`, `src/ravintio-zero/standards/skill-evaluation-standards.md`, new suite `test-0000642-req-004-score-standard.sh` in both trees | 1 | none | none |
| U4 | U1, U2, U3 | `docs/architecture-overview.md`, `docs/decisions-index.md`, `docs/dependency-graph.md`, `docs/adr/0372-local-skill-evaluation-suite.md`, both `component.yml` files, `plan/backlog/0000174-skill-evaluation-suite/` | 2 | Records the docs and the ADR status after the code lands | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A stub script can stand in for `claude` in tests | The tests need another seam |
| A-002 | `workflow-metrics.mjs` prints a `Breaches: N` line | The test fails and the runner reads the metrics table instead |

## Open Questions

None.
