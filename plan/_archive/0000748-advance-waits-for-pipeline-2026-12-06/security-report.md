# Security Report - 0000748-advance-waits-for-pipeline

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000748-advance-waits-for-pipeline
**Version:** 0.202.0

> It is advisory - the review makes no code changes. All findings require human review before action.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review

One subagent reviewed the diff against `dfa13bbf`. It ran experiments in scratch repos. It found no critical or high finding, one medium finding, and six low findings.

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | medium | injection | ravintio-zero | `scripts/id-collisions.mjs` rewrites and stages any file where a PR line holds the old id, such as `src/app.js`. The module did this before. The new command line runs it on each conflicting merge. | Limit the rewrite to `docs/adr/`, `plan/backlog/`, and the files that the PR added there | open, filed as entry 0000811 |
| S-002 | low | config | ravintio-zero | `scripts/pipeline-wait.mjs` reads the workflow file with no `lstat` or size cap. A symlink to `/dev/zero` exhausts memory. The attacker needs commit rights. | Require a regular file under 64 KB | open, filed as entry 0000811 |
| S-003 | low | config | ravintio-zero | `scripts/initiative-activate.mjs` uses `fs.existsSync` on the workflow file, so a dangling symlink skips the wait | Use `lstatSync` | open, filed as entry 0000811 |
| S-004 | low | injection | ravintio-zero | `scripts/initiative-queue.mjs check` passes `--base` to `git diff` with no `--end-of-options`. The caller controls the value. | Reject a base that starts with a dash | open, filed as entry 0000811 |
| S-005 | low | injection | ravintio-zero | The final `git add -A` in `scripts/id-collisions.mjs` reads a path such as `src/[ab].js` as a glob | Stage with `--literal-pathspecs` | open, filed as entry 0000811 |
| S-006 | low | config | ravintio-zero | `PIPELINE_WAIT_POLL=1e-9` makes a hot loop of `gh` calls. The variable is trusted. | Clamp the poll to at least 1 second | open, filed as entry 0000811 |
| S-007 | low | config | ravintio-zero | `scripts/id-collisions.mjs` crashes with a stack message on a mismatched `--ours` and `--theirs` pair. It fails closed. | Check that `--ours` is `HEAD` or an ancestor | open, filed as entry 0000811 |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | not applicable | none | not applicable | none |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| Option injection into `gh` or `git` | A branch, sha, or ref that starts with a dash | ravintio-zero | low | medium | `--branch` and `--sha` are validated and refs use `--end-of-options` | S-004 |
| Forged stop line | A workflow name that holds a newline and `I-D Advance: Blocked:` | ravintio-zero | low | medium | `pipeline-wait.mjs` strips colons and newlines, and its line starts `pipeline-wait:` | none |
| Early pass on a bad read | A failed, empty, or truncated `gh` read | ravintio-zero | medium | high | Every such read waits and then exits 1 | none |

## Risk register check

- R-001 stays open. The timeout line names the missing workflow.
- R-002 stays open and now has entry 0000812.
- R-003 has a mitigation. The command exits 2 when `HEAD` is no merge.

## Recommendations

1. Pick up entry 0000811, starting with S-001.
2. Pick up entry 0000812 so the merge queue and the driver call the wait.
