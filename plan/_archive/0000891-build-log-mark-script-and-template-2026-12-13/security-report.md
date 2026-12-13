---
title: "Security Report - 0000891-build-log-mark-script-and-template"
summary: "Security review of the mark script changes. No critical or high finding."
---
# Security Report - 0000891-build-log-mark-script-and-template

## Findings

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| Free text in `tests-run` and `rework` lines reaches the build log | `ravintio-zero/scripts/build-log-mark.mjs` | Low | The script refuses a line break in the text. The log is data and the driver never runs it. |
| `--log` path is caller-chosen | `ravintio-zero/scripts/build-log-mark.mjs` | Low | The script keeps its symlink refusal. It writes only the file it reads. |
| A regular expression built from the unit name | `ravintio-zero/scripts/build-log-mark.mjs` | Low | The unit name is escaped before it enters the expression, as before. `Close` allows only `P0` to `P4`. |
| No credential, network call, or dependency added | whole change | none | Not applicable. |

## Injection points

The new kinds write text into one line of a Markdown file. The script refuses a line break in the text, so a caller cannot add a second line. The `Close` argument matches `^P[0-4]$`.

## Risk register

The listed suites and the sync check mitigate R-001 to R-003.

## Overall risk rating

Low. No critical or high finding.
