# Security Report - Eval clone isolation

**Feature:** 0000903-eval-clone-isolation

## Summary

**Overall Risk Assessment:** medium
**Components Reviewed:** ravintio-zero
**Review Scope:** code review of `scripts/eval-run.mjs`

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | medium | config | ravintio-zero | `installPack` runs the `setup.sh` of `--ref` outside the sandbox. A ref that you do not trust runs code as your user. | The standard now says to name a trusted ref only. | accepted |
| S-002 | medium | config | ravintio-zero | The detached groups got no `SIGHUP`, so a closed terminal left a brief running. | `main` now stops the groups on `SIGHUP` and `SIGQUIT`. | mitigated |
| S-003 | medium | config | ravintio-zero | A process that starts a new session leaves the group that `stopGroup` stops. | The standard names the limit. Backlog 0000934 holds the live check. | open |
| S-004 | low | data-exposure | ravintio-zero | `childEnvironment` passes each `CLAUDE_` variable, which can include a parent session socket path. The old blocklist passed it too. | Check in the live run of backlog 0000934. | open |
| S-005 | low | data-exposure | ravintio-zero | An `OTEL_` header variable with a telemetry token still passes. Only Langfuse keys drop it. The old code did the same. | Check in the live run of backlog 0000934. | open |
| S-006 | low | injection | ravintio-zero | `skillInstalled` joins `--skill` into a path with no check. The maintainer types the flag. | None needed. | accepted |

## Dependency Audit

The change adds no package.

## Risk register check

- R-001: mitigated by `--pass-env`.
- R-002: open, as S-003.
- R-003: accepted.

## Recommendations

1. Run one live eval before you treat the sandbox as proven.
