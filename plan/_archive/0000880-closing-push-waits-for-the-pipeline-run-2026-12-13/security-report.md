# Security Report - Closing push waits for the pipeline run

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000880-closing-push-waits-for-the-pipeline-run
**Version:** 0.213.0

> It is advisory - the review makes no code changes. All findings require human review before action.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review, dependency audit

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | informational | injection | ravintio-zero | `merge-queue.mjs` `waitForPipeline` passes the branch and commit to `spawnSync` as an argument array. The commit must match `^[0-9a-f]{40}$`. | None | mitigated |
| S-002 | informational | injection | ravintio-zero | `initiative-run.mjs` `pipelineFinished` passes `feat/{featureId}` and the commit as an array. `FEATURE` validates the id and a 40-hex check validates the commit. | None | mitigated |
| S-003 | low | config | ravintio-zero | `MQ_PIPELINE_WAIT_BIN` and `RAVINTIO_PIPELINE_WAIT_BIN` replace the wait script. A person who controls the environment can make the wait pass. | Accept. `GH_BIN` already works the same way, and the environment is the operator's own. | accepted |
| S-004 | informational | data-exposure | ravintio-zero | The queue repeats the last line of the wait in its stop message. The line holds a run result, no secret. | None | mitigated |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| None added | n/a | none | n/a | none |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| A bad branch name runs a command | A crafted head branch name | `merge-queue.mjs` | low | medium | Array arguments, no shell | None |
| The wait passes a PR with a failed run | A stale commit | both scripts | low | medium | The commit comes from the PR head and the wait checks that exact commit | None |

## Recommendations

1. No action before production.

No finding is critical or high. The risk register needs no change.
