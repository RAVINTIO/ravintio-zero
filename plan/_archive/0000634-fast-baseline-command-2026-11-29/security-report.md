# Security Report - Fast baseline command

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000634-fast-baseline-command
**Version:** 0.172.0

> It is advisory - the review makes no code changes. All findings require human review before action.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | low | injection | ravintio-zero | `baseline-command.mjs` prints the `product.yml` value, and a phase then runs it with `sh -c`. A tampered `product.yml` runs its text. | The file is tracked and reviewed in a PR, as any test command is. The script itself imports no `child_process`. | accepted |
| S-002 | informational | config | ravintio-zero | The script reads one file and writes nothing. It has no path traversal, since `--file` is a caller flag. | None | accepted |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | none | none | low | none |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| A malicious baseline command | A PR edits `baselineCommand` | ravintio-zero | low | medium | PR review | none |

## Recommendations

1. Review any change to `baselineCommand` in a PR as code.
