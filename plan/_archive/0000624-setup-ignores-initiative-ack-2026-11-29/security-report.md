# Security Report - Setup ignores the initiative ack in consumers

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000624-setup-ignores-initiative-ack
**Version:** 0.159.0

> It is advisory - the review makes no code changes. All findings require human review before action.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | informational | injection | ravintio-zero | `setup.sh` (`initialize_repo`) appends fixed literals from a list in the script. No input reaches the appended text, and `grep -qxF --` reads each line as a fixed string. | None | false-positive |
| S-002 | informational | config | ravintio-zero | `setup.sh` and `setup.ps1` write to the consumer `.gitignore`, a file the consumer owns. The edit only appends and never removes or reorders a rule. | None. ADR 0359 records the trade-off. | accepted |
| S-003 | low | config | ravintio-zero | A symlinked root `.gitignore` takes the append through the link. Setup already writes through that path when it copies the pack file. | Leave as is. The `setup` writing-style code refuses links for its own files. | accepted |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | none | none | low | none |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| Ack committed to a public repo | A broad `git add plan` after `I-B Activate` | consumer repo | medium | low | The new ignore lines | none after this change |

## Recommendations

1. None before release. AC-2, AC-3, and the shared list test cover risk register entries R-001 to R-003.
