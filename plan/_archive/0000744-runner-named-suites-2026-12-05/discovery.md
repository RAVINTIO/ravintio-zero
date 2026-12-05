---
title: "Discovery - 0000744-runner-named-suites"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000744-runner-named-suites

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` and `docs/about.md` exist |
| Git pre-flight | `feat/0000744-runner-named-suites, cut by the driver, no commit of its own` |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.198.0`
- Prior features (`plan/_archive/`): 230 folders. The latest are `0000743-implement-preflight-and-linters` and `0000747-ship-order-and-suite-reuse`, both 2026-12-05.
- Constraining ADRs (unless superseded): ADR-0284 (shards), ADR-0303 (git isolation), ADR-0344 (suite marker), ADR-0352 (private temp folder), ADR-0386 (suite reuse).
- Component / data-ownership map (`docs/`): one component, `ravintio-zero`, which owns the test runner.

## Backlog

- `0000726-run-named-suites-like-the-runner`, priority medium, pulled in.
- Queue: no item names step 11.

## Signals read

- `run-tests.sh` takes no arguments. It has no time limit for a suite.
- The runner sets the suite environment in `run_suite_body` and in the lines before it.
- Many suites copy `run-tests.sh` into a fixture with only some helper files.
- CI run 47494063141: the slowest Bash shard took 6 minutes 18 seconds for its whole set of suites.
