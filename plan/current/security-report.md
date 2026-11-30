# Security Report - Skill evaluation suite

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000642-skill-evaluation-suite
**Version:** 0.183.0

> It is advisory - the review makes no code changes. All findings require human review before action.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | low | injection | ravintio-zero | `eval-run.mjs` passes the brief text to `claude -p` as one argument with `spawnSync` and no shell, so brief text cannot inject a command | none | mitigated |
| S-002 | low | config | ravintio-zero | `--claude-args` adds arguments such as a permission mode. A maintainer who sets a permissive mode lets the model act inside the clone | The default adds no mode. The standard says to set one on purpose. The clone keeps the live repo apart | accepted |
| S-003 | low | data-exposure | ravintio-zero | The runner keeps each run's `claude` output in `claude-output.txt` in the output folder, which may hold prompts and replies | The default folder sits in the system temp folder. The runner reads and writes no credential | accepted |
| S-004 | informational | config | ravintio-zero | The CI guard reads `CI` and `GITHUB_ACTIONS`. A CI system that sets neither runs the suite if it passes `--yes` | No workflow runs the suite, and `--yes` is required | accepted |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | none | none | low | none |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| Unexpected paid model calls | A CI job or a stray run starts the suite | ravintio-zero | low | medium | CI guard, required `--yes`, no workflow job | none |
| A run changes the live repo | The model edits files in its working folder | ravintio-zero | low | high | Each run works in its own clone | none |

## Recommendations

1. None before release. The risk register entries R-001, R-002, and R-004 stay mitigated as written.
