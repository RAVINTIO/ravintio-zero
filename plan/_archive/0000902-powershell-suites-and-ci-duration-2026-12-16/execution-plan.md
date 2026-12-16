# Execution Plan - PowerShell suites and CI duration

**Feature:** 0000902-powershell-suites-and-ci-duration
**Version:** 0.230.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-weighted-shards.md](requirements/req-001-weighted-shards.md) | Split suites by weight |
| [req-002-setup-crash-name.md](requirements/req-002-setup-crash-name.md) | Name a setup crash |
| [req-003-langfuse-check-name.md](requirements/req-003-langfuse-check-name.md) | Declare the check name |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | CI run time | 420 seconds or less | `gh run view` on several runs |

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Shard split | `test-0000409-req-001-runner-shards.sh`, no weights file in its fixture, no edit | U1 |
| Workflow job edit | `test-0000751-req-001-ci-client-job.sh`, `test-0000409-req-002-workflow-shards.sh`, no edit expected | U1 |
| Non-suite file | `run-tests.sh` list of known files gains both weights files | U1 |
| New test file | three suites in both test trees | U1 |
| Living doc edit | suites that read `docs/architecture-overview.md`, checked in U2 | U2 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/ravintio-zero/tests/run-tests.sh | 5825a6b2 | U1 |
| src/ravintio-zero/tests/run-tests.ps1 | a885206b | U1 |
| src/ravintio-zero/tests/helpers/setup-workspace.ps1 | c269f565 | U1 |
| .github/workflows/ravintio.yml | c3e164ac | U1 |
| src/ravintio-zero/tests/shard-weights.tsv | new | U1 |
| src/ravintio-zero/tests/shard-weights-windows.tsv | new | U1 |
| src/ravintio-zero/tests/README.md | 0d90ea72 | U2 |
| docs/architecture-overview.md | 5825a6b2 | U2 |
| docs/decisions-index.md | c3e164ac | U2 |

## Concurrency plan

Each code file lists both `src/ravintio-zero/` and its installed copy.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | runners, weights files, test helper, workflow, three suites | 1 | three small changes run inline as one unit | none |
| U2 | U1 | `docs/architecture-overview.md`, `docs/decisions-index.md`, `src/ravintio-zero/tests/README.md` | 2 | documents what U1 builds | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Suite times stay stable between runs | Shards grow uneven |
