# Execution Plan - CI runs the real Langfuse client tests

**Feature:** 0000751-ci-runs-langfuse-client-tests
**Version:** 0.202.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-ci-client-job.md](requirements/req-001-ci-client-job.md) | A CI job installs the locked packages and runs the client suite |
| [req-002-require-switch.md](requirements/req-002-require-switch.md) | A switch fails the suite if the packages are absent |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | The new job stays short | under 5 minutes | the job duration on the step pull request |
| NFR-002 | Security | The job holds no write right | read-only contents and 0 secrets | the new suite |

## API Summary

None. The feature adds no endpoint.

## Data Model Summary

None.

## Component Interactions

The job runs the client suite. The suite runs the installed `eval-run.mjs` against a local stub server.

## Pass signal paths

The job judges the client suite by exit 0. These paths lead to a result:

| Path | Exit | Verdict | Criterion |
|------|------|---------|-----------|
| Every test passes | 0 | pass | REQ-001 AC-3 |
| No package folder, so the suite skips | 0 without the switch, non-zero with it | fail in the job | REQ-002 AC-1 and AC-2 |
| A partial install lacks another package | non-zero, because the real client tests fail | fail | REQ-001 AC-3 |
| `npm ci` fails | the job step fails before the suite | fail | REQ-001 AC-1 |
| A test fails | non-zero | fail | REQ-001 AC-3 |

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Workflow job or step edit | `test-0000019-req-002-component-yml-matcher.sh` and its copy in `regression/` | unit-1 |
| Workflow job or step edit | `test-0000031-req-002-single-route.sh`, `test-0000036-req-005-windows-ci-job.sh` | unit-1 |
| Workflow job or step edit | `test-0000037-req-001-drop-telemetry-ci-job.sh`, `test-0000037-req-006-bash-suites-ci-job.sh` | unit-1 |
| Workflow job or step edit | `test-0000042-req-008-pack-prose.sh`, `test-0000151-req-015-faster-powershell-ci.sh` | unit-1 |
| Workflow job or step edit | `test-0000160-req-005-consumer-migration.sh` and `.ps1`, `test-0000189-req-002-renamed-names.sh`, `test-0000189-req-005-consumer-migration.sh` | unit-1 |
| Workflow job or step edit | `test-0000169-req-003-attribution-check-in-ship-and-ci.sh`, `test-0000169-req-006-release-tag-ci-and-ship-flow.sh` | unit-1 |
| Workflow job or step edit | `test-0000207-req-004-codex-ci-check.sh`, `test-0000317-req-001-003-004-rules-ignores-checks.sh` | unit-1 |
| Workflow job or step edit | `test-0000319-req-002-ci-jobs.sh`, `test-0000321-req-003-ci-index-check.sh`, `test-0000327-req-002-ci-job.sh` | unit-1 |
| Workflow job or step edit | `test-0000355-req-003-workflow-marker.sh`, `test-0000355-req-004-branch-cleanup.sh` | unit-1 |
| Workflow job or step edit | `test-0000382-req-006-pack-facts-file.sh`, `test-0000385-req-003-clean-clone.sh`, `test-0000390-req-003-enforcement-points.sh` | unit-1 |
| Workflow job or step edit | `test-0000394-req-002-pinned-actions.sh`, `test-0000397-req-003-ci-uses-source.sh`, `test-0000409-req-002-workflow-shards.sh` | unit-1 |
| Workflow job or step edit | `test-0000558-req-001-concurrency.sh`, `test-0000644-req-005-consumer-install.sh` | unit-1 |
| Backlog entry id | none found | unit-1 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, and a second write target under `src/ravintio-zero/tests/` | unit-1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | unit-1 |
| Prose rewrite or test docs edit | `test-0000037-req-006-bash-suites-ci-job.sh`, `test-0000643-req-006-docs.sh` | unit-2 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `.github/workflows/ravintio.yml` | 85db5455 | unit-1 |
| `src/ravintio-zero/tests/test-0000643-req-007-rejected-upload.sh` | a597e758 | unit-1 |
| `ravintio-zero/tests/test-0000643-req-007-rejected-upload.sh` | a597e758 | unit-1 |
| `src/ravintio-zero/tests/test-0000751-req-001-ci-client-job.sh` | new | unit-1 |
| `ravintio-zero/tests/test-0000751-req-001-ci-client-job.sh` | new | unit-1 |
| `src/ravintio-zero/tests/README.md` | 1026a6dd | unit-2 |
| `ravintio-zero/tests/README.md` | 1026a6dd | unit-2 |
| `src/ravintio-zero/standards/skill-evaluation-standards.md` | 8eeaa1b9 | unit-2 |
| `ravintio-zero/standards/skill-evaluation-standards.md` | 8eeaa1b9 | unit-2 |
| `docs/architecture-overview.md` | dfa13bbf | unit-2 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| unit-1 | none | `.github/workflows/ravintio.yml`, the client suite and the new suite in both test trees | 1 | Two small edits that one agent builds with one failing suite | none |
| unit-2 | unit-1 | `docs/architecture-overview.md`, the test README and the evaluation standard in both trees | 2 | The docs describe the finished job | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | `ubuntu-latest` ships Node.js 22 or later | The job fails on the step pull request |

## Open Questions

None.
