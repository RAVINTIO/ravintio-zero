---
title: "Risk Register - 0000639-grep-q-pipefail-check"
summary: "Technical risks with their mitigations."
status: "active"
version: "0.182.0"
---
# Risk Register - 0000639-grep-q-pipefail-check

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000639-grep-q-pipefail-check
**Version:** 0.182.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | The bulk edit of 64 files breaks a suite or changes an assertion result. | medium | medium | Run each edited suite solo before and after, and compare the pass and fail counts. CI runs the full suite. | open |
| R-002 | technical | A hit spans more than one line, so the line scan misses it. | low | low | The scan covers the one-line form. A multi-line pipe stays out of scope until one appears. | open |
| R-003 | technical | The full suite exceeds the local time limit. | medium | low | Run the edited suites locally and leave the full run to CI. The P3 report says so. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Dropping `q` and sending output to `/dev/null` keeps each assertion's result. | A converted suite changes result, and the solo run shows it. | open |
| A-002 | Each hit has `grep` options of `q` with `F`, `E`, `i`, `x`, or `--`. | The script skips the line and the style test lists it. | open |
