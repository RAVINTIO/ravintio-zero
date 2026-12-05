---
title: "Security Report - Ship order and one full suite run"
summary: "Security review of step 14: no critical or high finding, and three reuse gaps closed."
status: "active"
version: "0.1.0"
---
# Security Report - Ship order and one full suite run

**Skill:** [validate-and-accept](../../ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000747-ship-order-and-suite-reuse
**Version:** 0.195.0

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review of the branch diff

A subagent rated the first diff medium. The three fixes below lower the rating to low.

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | medium | config | ravintio-zero | `suite-reuse.mjs`: a run of one shard could pass | Refuse output with a shard line | mitigated |
| S-002 | medium | config | ravintio-zero | `suite-reuse.mjs`: a nested summary could make a stopped run look finished | Refuse signal exits and codes other than 0 and 1 | mitigated in part, see backlog 0000776 |
| S-003 | low | config | ravintio-zero | `suite-reuse.mjs`: a moved `HEAD` over restored files could pass | Compare `HEAD` with the tested commit | mitigated |
| S-004 | low | config | ravintio-zero | `suite-reuse.mjs`: a tree or skill change hides behind an inherited failed suite, as in a fresh P3 run | Judge the runner's other failure lines | open, backlog 0000776 |
| S-005 | low | config | ravintio-zero | `suite-reuse.mjs`: local git settings, such as replace refs, can hide a change | Turn those settings off in the git calls | open, backlog 0000776 |
| S-006 | low | injection | ravintio-zero | `sh -c "{command}"` in two skills lets the outer shell expand a `$` in `baselineCommand` | Pass the command with no outer expansion | open, backlog 0000776 |
| S-007 | low | config | ravintio-zero | A hand-written output file meets every condition | CI runs the full suite on the pull request head | accepted |
| S-008 | low | config | ravintio-zero | Changes under `plan/current/` never force a new run | CI runs the full suite on the pull request head | accepted |

The review found no injection through the output file, no path traversal, no credential, and no new package. The script calls git with argument arrays and never prints a line of the output file.

## Dependency Audit

No package changed.

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| P3 accepts a run that did not pass the tree | A stale or edited output file | ravintio-zero | low | medium | The script exits 1 on a failed condition, and CI runs the suite | S-004 and S-005 |

## Risk register

- R-001: mitigated in part. S-004 and S-005 stay open.
- R-002: mitigated. The skill text holds 1718 lines against a cap of 1720.
- R-003: mitigated. An unreadable output file exits 1.

## Limits

A hook blocked the reviewer's fixture script, so its attack experiments did not run. The reviewer found the issues by reading code. The new suite then showed S-001 and S-003 as failing cases before the fix.

## Recommendations

1. Build backlog entry 0000776.
