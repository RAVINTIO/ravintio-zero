---
title: "Security Report - 0000738-reserve-ids-against-base"
summary: "Review of the base counter read in reserve-id.mjs. One High finding, fixed in this run."
---
# Security Report - Steps reserve ids against the base counter

**Skill:** [validate-and-accept](../../../ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000738-reserve-ids-against-base
**Version:** 0.190.0

## Summary

**Overall Risk Assessment:** medium
**Components Reviewed:** ravintio-zero
**Review Scope:** code review of `ravintio-zero/scripts/reserve-id.mjs` by a fresh-context reviewer

No Critical or High finding stays open.

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | high | injection | ravintio-zero | A tracked folder posing as a bare repository supplied `uploadpack`, so a fresh clone could run a command | Require a `.git` entry at the root and set `safe.bareRepository=explicit` | mitigated |
| S-002 | medium | config | ravintio-zero | A copied folder with a hostile `.git/config` can run a command through `uploadpack` or `core.sshCommand`. A clone can't carry that file. | `protocol.ext.allow=never` closes one route. Reserve only in repos that the user trusts. | accepted |
| S-003 | medium | injection | ravintio-zero | A chart that is a link or a pipe could exhaust memory or block | Require a regular file of 1 MB or less | mitigated |
| S-004 | medium | config | ravintio-zero | A very large base value widened the counter or blocked each reservation | Ignore a base that can't fit the local width, and warn | mitigated |
| S-005 | low | config | ravintio-zero | `--init` took its width from a short base | Keep the local width | mitigated |
| S-006 | low | config | ravintio-zero | An inherited `GIT_DIR` skipped the base read without a warning | Remove the repo variables from the git environment | mitigated |
| S-007 | low | config | ravintio-zero | An `ssh` child can outlive the 30 second timeout, and the two calls can wait about 60 seconds | Set `ssh` batch mode with one overall limit | open |
| S-008 | low | data-exposure | ravintio-zero | Two unmerged steps can reserve one id | The merge queue renumbers with `id-collisions.mjs` | accepted |

The review traced argument injection and path traversal and found no fault. Git receives an argument array, and the branch pattern has anchors at both ends. A password in a remote URL didn't appear in the output.

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | not applicable | none | low | none |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| Command execution | Hostile repo content during a reservation | ravintio-zero | low | high | S-001 and S-003 fixes | S-002 for a copied folder |

## Risk register check

The code mitigates R-001, R-003, R-004, and R-005. R-002 and R-006 stay accepted.

## Recommendations

1. Reserve ids only in repos that the user trusts, because git honours their local config.
2. Bound the whole remote read with one limit (S-007).
