# Security Report - 0000881-queue-check-reads-and-recovery

**Skill:** [validate-and-accept](../../ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000881-queue-check-reads-and-recovery
**Version:** 0.214.0

> It is advisory. The review makes no code changes.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | low | injection | ravintio-zero | `billing-failure.mjs` puts a GitHub annotation message into a stop line. The helper strips control characters, cuts the quote to 300 characters, and never runs the text. The sha and the run id pass a hex and a digit check before use in a `gh api` path. | Accept. | mitigated |
| S-002 | low | injection | ravintio-zero | `merge-queue.mjs` passes the PR head branch name to `git push origin HEAD:{branch}`. It refuses an empty name and a name that starts with a dash. Every call takes an argument array. | Accept. | mitigated |
| S-003 | low | config | ravintio-zero | The conclusion read counts a pending check as passed when every run of the head is `completed` with `success`. A required check with no run could pass early. The pipeline wait still runs after the read. | Accept. | accepted |
| S-004 | informational | config | ravintio-zero | No hook, guard, or check widens. `coordinator-merge.mjs` keeps its refusal of a dirty tree. | None. | mitigated |

## Dependency Audit

No dependency added.

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| A crafted annotation injects terminal text | A check annotation holds escape codes | merge-queue, activate | low | low | Control characters become spaces and the quote stops at 300 characters | none |
| The recovery commit loops | Held runs stay queued after the commit | merge-queue | low | low | The recovery runs once for each wait, then the queue stops | none |

## Recommendations

1. None.

The risk register holds no unmitigated critical or high finding.
