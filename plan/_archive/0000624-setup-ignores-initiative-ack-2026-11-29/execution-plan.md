# Execution Plan - Setup ignores the initiative ack in consumers

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000624-setup-ignores-initiative-ack
**Version:** 0.159.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-ignore-initiative-ack.md](requirements/req-001-ignore-initiative-ack.md) | Setup git-ignores `plan/.initiative-ack` with or without a consumer `.gitignore` |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Compatibility | Setup changes no existing line of a consumer `.gitignore` | 0 changed lines | AC-2 compares the file before and after |
| NFR-002 | Idempotence | A second setup run adds no line | 0 added lines | AC-3 counts the line |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature changes setup scripts and one ignore file.

## Component Interactions

```mermaid
flowchart LR
    A[setup.sh and setup.ps1] -->|append missing lines| B[Consumer .gitignore]
    B -->|ignores| C[plan/.initiative-ack]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-001 |
| Pack content | `test-0000042-req-010-pack-wording-allowlist.sh` | U-001 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `run-tests.sh` and `run-tests.ps1` | U-001 |
| Output order (new setup output line) | none found for `already exists at root` in `ravintio-zero/tests/` | U-001 |
| Fixture-pinned line | none found in `ravintio-zero/tests/fixtures/` | U-001 |
| Regression copies | none found in `ravintio-zero/tests/regression/` | U-001 |
| Backlog entry id | none found for 0000604 | U-002 |
| Prior art | `test-0000357-req-004-prefix-misses-ignored.sh` checks both ignore files | U-001 |

## Branch-point reads

Base `origin/initiative/0000613-full-backlog` at 37fd7950, read after `git fetch origin`.

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/setup.sh` and its `src/` copy | 6e5ffc15 | U-001 |
| `ravintio-zero/setup.ps1` and its `src/` copy | 6e5ffc15 | U-001 |
| `ravintio-zero/.gitignore` | d1ced4e7 | U-001 |
| `src/ravintio-zero/.gitignore` | c269f565 | U-001 |
| `ravintio-zero/tests/test-0000624-req-001-ignore-initiative-ack.sh` and its `src/` copy | new | U-001 |
| `docs/architecture-overview.md` | 37fd7950 | U-002 |
| `docs/decisions-index.md` | 37fd7950 | U-002 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-001 | none | `setup.sh`, `setup.ps1`, `.gitignore`, and `test-0000624-req-001-ignore-initiative-ack.sh`, each in both trees | 1 | One small change with one test, no second unit to batch with | none |
| U-002 | U-001 | `docs/architecture-overview.md`, `docs/decisions-index.md`, `docs/adr/0359-setup-appends-required-ignore-lines.md`, `plan/changelog/` | 2 | The docs describe the finished unit | none |

U-002 is the living docs unit. It has no executable check, so it logs `RED:` and `GREEN:` lines with class `docs`. Each line names the prose check.

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | `plan/.prefix-misses.log` also belongs in the required list. | A consumer still tracks the log. |
| A-002 | A test can copy the pack into a temp repo and run `setup.sh`. | The test calls a harness. |

## Open Questions

None.
