# Execution Plan - 0000737-driver-live-stops-and-resumes

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000737-driver-live-stops-and-resumes
**Version:** 0.195.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| none | plan | none |

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-live-stop-record.md](requirements/req-001-live-stop-record.md) | Keep a stop live until a resolve follows |
| [req-002-uncounted-resume.md](requirements/req-002-uncounted-resume.md) | Skip the resume count after a resolve |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | The driver reads the log of a running step often | At least once a second | Code review and the suite |
| NFR-002 | Security | The record file is private | Mode 600 | Suite assertion |

## API Summary

No API.

## Data Model Summary

| Entity | Owner Component | Key Fields | Relationships |
|--------|----------------|------------|--------------|
| Stop record | ravintio-zero | `featureId`, `line`, `resolved` | One for each step with a live stop |

## Component Interactions

```mermaid
flowchart LR
    A[initiative-run.mjs] -->|import| B[step-stops.mjs]
    B -->|read| C[step build log]
    B -->|write| D[stop record]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| New test file | `test-0000737-req-001-live-stop.sh` in both trees, checked by `test-0000164-req-008` | req-001 |
| New test file | `test-0000737-req-002-uncounted-resume.sh` in both trees | req-002 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | living-docs |
| Backlog entry id 0000692 and 0000706 | none found | living-docs |
| Pack content, a new script | `test-0000042-req-010-pack-wording-allowlist.sh` | req-001 |
| Output order, a new resume line | every `test-*driver*` and `test-*resume*` suite | req-002 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/scripts/initiative-run.mjs` | 8af057ae | req-001, req-002 |
| `ravintio-zero/scripts/step-stops.mjs` | new | req-001, req-002 |
| `ravintio-zero/standards/roadmap-standards.md` | 63e76d1c | living-docs |
| `ravintio-zero/component.yml` | 09b69a00 | living-docs |
| `docs/architecture-overview.md` | 09b69a00 | living-docs |
| `docs/dependency-graph.md` | 85db5455 | living-docs |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| req-001 | none | `step-stops.mjs`, `initiative-run.mjs`, one suite, both trees | 1 | both requirements write the driver | none |
| req-002 | req-001 | `step-stops.mjs`, `initiative-run.mjs`, one suite, both trees | 2 | writes the files of req-001 | none |
| living-docs | req-002 | `roadmap-standards.md`, `component.yml`, `docs/architecture-overview.md`, `docs/dependency-graph.md`, `docs/how-zero-works.md` | 3 | describes the finished behaviour | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A step writes and rewrites a stop line in separate tool calls | The driver never sees the line |

## Open Questions

| ID | Question | Blocking |
|----|----------|----------|
| none | none | none |
