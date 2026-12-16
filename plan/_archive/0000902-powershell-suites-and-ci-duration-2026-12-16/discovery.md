---
title: "Discovery - 0000902-powershell-suites-and-ci-duration"
summary: "Raw discovery-pass findings for initiative step 26."
---
# Discovery - 0000902-powershell-suites-and-ci-duration

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` and `src/` are present |
| Git pre-flight | `feat/0000902-powershell-suites-and-ci-duration`, cut by the driver from the initiative branch |
| Skills inbox | empty |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.229.0`
- Prior features: 0000899, 0000900, and 0000901, all on 2026-12-16
- Constraining ADRs:
  - ADR-0284: CI runs suites in shards
  - ADR-0308: the workflow metrics report CI duration
  - ADR-0393: one job installs the Langfuse packages
- Component map: the change sits in `src/ravintio-zero/` tests, `.github/workflows/`, and the installed copy.

## Findings for this step

| Entry | Finding |
|-------|---------|
| 0000758 | `Invoke-Setup` in `tests/helpers/setup-workspace.ps1` returns the exit code. A crash prints no name or PowerShell version. |
| 0000672 | The threshold is 420 seconds. Recent green runs took about 470 to 510 seconds. |
| 0000679 | Windows shards run 250 to 500 seconds. `run-tests.ps1` picks a shard by suite index modulo 4. |
| 0000817 | The job `eval-langfuse-client` runs on each pull request. The chart limits the step to the workflow. |

The longest Linux Bash shard also reaches 500 seconds, so Windows shards alone do not clear 420 seconds.
