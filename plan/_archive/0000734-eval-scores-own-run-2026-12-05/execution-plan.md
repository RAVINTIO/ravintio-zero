# Execution Plan - The eval runner scores only the brief's own run

**Feature:** 0000734-eval-scores-own-run
**Version:** 0.190.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-own-run-folder.md](requirements/req-001-own-run-folder.md) | Score only the brief's own run folder |
| [req-002-clean-clone.md](requirements/req-002-clean-clone.md) | Start each brief in a clean clone |
| [req-003-sandboxed-permissions.md](requirements/req-003-sandboxed-permissions.md) | Run each brief sandboxed with its permissions |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Security | No stub brief run changes the source repo | 0 changed refs | The suite compares the refs before and after |

## API Summary

None.

## Data Model Summary

No change to `results.json`.

## Component Interactions

```mermaid
flowchart LR
    A[eval-run.mjs] -->|clone and settings| B[brief clone]
    A -->|claude -p| B
    A -->|run folder| C[workflow-metrics.mjs]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Backlog entry id 0000722 and 0000724 | none found | U1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh`, no pinned line changes | U1 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, and a second copy under `src/ravintio-zero/tests/` | U1 |
| Runner behaviour | `test-0000642-req-001-002-runner.sh`, `test-0000643-req-002-runner-options.sh`, `test-0000643-req-004-no-key.sh`, `test-0000643-req-007-rejected-upload.sh` | U1 |
| Prose rewrite | `test-0000642-req-004-score-standard.sh`, `test-0000643-req-006-docs.sh` | U2 |
| Pack content | none found, because the run adds no content file | U2 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/scripts/eval-run.mjs` | a597e758 | U1 |
| `ravintio-zero/tests/test-0000734-req-001-eval-own-run.sh` | new | U1 |
| `ravintio-zero/standards/skill-evaluation-standards.md` | a597e758 | U2 |
| `ravintio-zero/component.yml` | dc8b9c54 | U2 |
| `docs/architecture-overview.md` | 85db5455 | U2 |
| `docs/decisions-index.md` | dc8b9c54 | U2 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | `src/ravintio-zero/scripts/eval-run.mjs`, `ravintio-zero/scripts/eval-run.mjs`, `src/ravintio-zero/tests/test-0000734-req-001-eval-own-run.sh`, `ravintio-zero/tests/test-0000734-req-001-eval-own-run.sh` | 1 | REQ-001 to REQ-003 edit one function in one script | none |
| U2 | U1 | `src/ravintio-zero/standards/skill-evaluation-standards.md`, `ravintio-zero/standards/skill-evaluation-standards.md`, `src/ravintio-zero/component.yml`, `ravintio-zero/component.yml`, `docs/architecture-overview.md`, `docs/decisions-index.md` | 2 | The docs describe the finished runner | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The `claude` login does not depend on user settings | A maintainer with an `apiKeyHelper` there cannot run a brief |

## Open Questions

None.
