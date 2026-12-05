---
title: "Verification Report - 0000746-build-log-check-fixes"
summary: "Each acceptance criterion observed by running the script, plus the check results."
status: "active"
version: "0.1.0"
---
# Verification Report - 0000746-build-log-check-fixes

## What ran

- A scratch script built throwaway git repositories and ran `ravintio-zero/scripts/build-log-check.mjs` against them.
- The script also ran the unit mode against hand-written logs.
- Nothing needed a server or a container.

## Acceptance criteria

| Criterion | Method | Outcome | Observation |
|-----------|--------|---------|-------------|
| REQ-001 AC-1 | Merge a base commit into a step with no own code | verified | No `Early Complete` line |
| REQ-001 AC-2 | Add own code after the `Complete:` time, beside an older merged base commit | verified | `Early Complete: P2` dates the own commit at 13:00:00 |
| REQ-002 AC-1 | Run the unit mode on a bad unit, an absent unit, and no name | verified | Exit 1 with two findings, exit 1 with one finding, exit 2 |
| REQ-002 AC-2 | Run the unit mode on a good unit beside a bad one, with no phase blocks | verified | Exit 0 and `build-log-check: unit clean` |
| REQ-002 AC-3 | Read the implement skill, and run the command on this run's own units | verified | The rule `implement-unit-check` is present. The unit mode printed `unit clean` for `U-all`. |
| REQ-003 AC-1 | Commit a line timed 60 seconds after its commit | verified | One finding for that line |
| REQ-003 AC-2 | Commit lines timed 5 and 6 seconds after their commit | verified | 5 seconds passes and 6 seconds fails |
| REQ-003 AC-3 | Read the finding | verified | It names line 3, the logged time, and the commit time |
| NFR-001 | Time the unit mode on a 1000-line log | verified | 0.114 seconds |

AC-2 of REQ-003 also covers a time before its commit. The suite `test-0000746-req-003-commit-time.sh` covers that case.

## Requirement coverage

| Requirement | Test |
|-------------|------|
| REQ-001 | `test-0000746-req-001-check-13-range.sh` |
| REQ-002 | `test-0000746-req-002-unit-check.sh` |
| REQ-003 | `test-0000746-req-003-commit-time.sh` |

## Checks

| Check | Result |
|-------|--------|
| Library audit | no dependency added |
| Lint: `prose-check.mjs`, `pack-facts.mjs`, `sync-installed.mjs` | pass |
| Syntax: `node --check` on the script | pass |
| Typecheck | none in this stack |
| Full suite in a clean clone | 601 feature suites and 19 regression suites passed, reused from P2 |
| Baseline | 598 feature suites and 19 regression suites passed, no failure |
| Build | none in this stack |
| Archetype gates | no gates installed |

The docs edit pass changed three docs after the suite run. The agent then ran `test-0000646-req-001`, `test-0000743-req-001-002`, and `test-0000042-req-008`, and all passed.

## Limits

- The installed copy of the implement skill under `.claude/` gains the new rule only after a setup rerun.
- The runs used macOS. CI also runs Ubuntu and Windows.
