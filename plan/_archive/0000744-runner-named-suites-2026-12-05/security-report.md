---
title: "Security Report - runner-named-suites"
summary: "Review of suite arguments and the suite time limit in run-tests.sh."
status: "active"
version: "0.1.0"
---
# Security Report - runner-named-suites

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000744-runner-named-suites
**Version:** 0.199.0

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review of `src/ravintio-zero/tests/run-tests.sh`

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | low | config | ravintio-zero | A process that leaves the process tree of its suite survives the limit (`run-tests.sh`, `LIMIT_PL`) | Accept. Quiet mode captures output in a file, so the runner still ends | accepted |
| S-002 | low | config | ravintio-zero | If `ps` fails at the limit, the program stops only the suite process, and its children survive | Accept. `ps` exists on macOS and Linux | accepted |
| S-003 | informational | injection | ravintio-zero | The runner prints an unknown suite argument and a bad limit value as typed | Accept. The caller supplies both on their own terminal | accepted |
| S-004 | informational | config | ravintio-zero | In the 2 seconds between `TERM` and `KILL`, the system could reuse a process id | Accept. The window is short | accepted |

## Checks

- Suite arguments: the runner runs only a `test-*.sh` or `test-*.ps1` file whose folder is `tests/` or `tests/regression/`. It uses no `eval`.
- `RAVINTIO_SUITE_TIMEOUT`: the runner accepts 1 to 6 digits with no leading zero.
- The Perl program receives the command as an argument list, with no shell.
- Temp files: `mktemp` makes each quiet output file in the private run folder.
- Credentials: the change reads and writes none.

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | none | none | low | none |

## Risk register cross-reference

| Risk | State |
|------|-------|
| R-001 | mitigated by the REQ-003 cases |
| R-002 | open, accepted (S-001) |
| R-003 | open, accepted |
| R-004 | mitigated, because the full suite passed |

## Recommendations

1. None before release
