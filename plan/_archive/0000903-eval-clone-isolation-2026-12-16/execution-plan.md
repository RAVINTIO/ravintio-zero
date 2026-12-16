# Execution Plan - Eval clone isolation

**Feature:** 0000903-eval-clone-isolation
**Status:** active

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-installed-pack.md](requirements/req-001-installed-pack.md) | Each clone holds the pack of the ref |
| [req-002-process-group-stop.md](requirements/req-002-process-group-stop.md) | No brief process outlives its brief |
| [req-003-variable-allowlist.md](requirements/req-003-variable-allowlist.md) | A brief gets listed variables only |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | Setup adds little time to a brief | under 60 seconds | timed in P3 with a real clone |
| NFR-002 | Security | No unlisted variable reaches a child | 0 variables | suite case |

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1 |
| Fixture repo holds no pack | `test-0000642-req-001-002-runner.sh` | U1 |
| Fixture repo holds no pack, stub variables | `test-0000643-req-002-runner-options.sh` | U1 |
| Fixture repo holds no pack, stub variables | `test-0000643-req-004-no-key.sh` | U1 |
| Fixture repo holds no pack | `test-0000643-req-007-rejected-upload.sh` | U1 |
| Fixture repo holds no pack, stub variables | `test-0000734-req-001-eval-own-run.sh` | U1 |
| New non-suite file | `run-tests.sh` and `run-tests.ps1` helper lists, in both trees | U1 |
| New test file | `test-0000164-req-008` style suite, `test-0000314-req-003-suite-keeps-step-logs.sh` | U1 |
| Living doc edit | `test-0000643-req-006-docs.sh`, `test-0000642-req-004-score-standard.sh`, `test-0000734-req-001-eval-own-run.sh` | U2 |
| Backlog entry id | none found | none |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/scripts/eval-run.mjs` | 372288f8 | U1 |
| `ravintio-zero/tests/test-0000642-req-001-002-runner.sh` | 5858a192 | U1 |
| `ravintio-zero/tests/test-0000643-req-002-runner-options.sh` | a597e758 | U1 |
| `ravintio-zero/tests/test-0000643-req-004-no-key.sh` | a597e758 | U1 |
| `ravintio-zero/tests/test-0000643-req-007-rejected-upload.sh` | e46f215e | U1 |
| `ravintio-zero/tests/test-0000734-req-001-eval-own-run.sh` | 372288f8 | U1 |
| `ravintio-zero/standards/skill-evaluation-standards.md` | e46f215e | U2 |
| `docs/architecture-overview.md` | f97b61d2 | U2 |
| `docs/decisions-index.md` | f97b61d2 | U2 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | `src/ravintio-zero/scripts/eval-run.mjs`, `ravintio-zero/scripts/eval-run.mjs`, `src/ravintio-zero/tests/`, `ravintio-zero/tests/` | 1 | All three requirements edit one script | none |
| U2 | U1 | `src/ravintio-zero/standards/skill-evaluation-standards.md`, `ravintio-zero/standards/skill-evaluation-standards.md`, `docs/architecture-overview.md`, `docs/decisions-index.md` | 2 | The living docs describe U1 | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | `HOME` and the listed variables carry the model login. | A brief fails until the maintainer adds the variable. |

## Open Questions

None.
