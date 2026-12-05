---
title: "Security Report - 0000746-build-log-check-fixes"
summary: "Review of the build log check changes. No critical or high finding."
status: "active"
version: "0.1.0"
---
# Security Report - 0000746-build-log-check-fixes

## Findings

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| Check 13 now skips a phase whose artefact commits all arrive through a merge. A step could move work to a side branch and pass the check. | `ravintio-zero/scripts/build-log-check.mjs`, `ownCommitLookup` | Low | Not mitigated. Check 10 already reads this range, and ADR-0387 records the limit. |
| The unit mode applies check 7 only. A caller could read `unit clean` as a clean log. | `ravintio-zero/scripts/build-log-check.mjs`, unit mode | Low | The clean line says `unit clean`. Ship still runs the full check. |
| The unit mode prints the unit name from its argument, with no filter for control characters. | `ravintio-zero/scripts/build-log-check.mjs`, unit mode | Low | Not mitigated. The caller supplies the name, and full mode already prints unit names. |

## Review areas

- **Injection points:** `git` runs with an argument array and no shell. The unit name never reaches a pattern, a path, or a command.
- **Credential handling:** the change reads no secret.
- **Path traversal:** the script reads the log path that the caller passes, as before.
- **Dependency risk:** the change adds no dependency.
- **Data exposure:** findings print times, line numbers, and unit names from the log.

## Risk register

| Risk | State |
|------|-------|
| R-001 | Open. A time more than 5 seconds ahead now fails ship. |
| R-002 | Mitigated. The full suite passed. |
| R-003 | Accepted. See the first finding. |

## Overall rating

Low. No critical or high finding.

## Before production

1. Rerun setup after the merge, so the installed implement skill holds the unit check rule.
