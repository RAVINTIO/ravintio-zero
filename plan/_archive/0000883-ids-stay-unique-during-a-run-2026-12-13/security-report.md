# Security Report - 0000883 ids stay unique during a run

**Skill:** [validate-and-accept](../../ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000883-ids-stay-unique-during-a-run
**Version:** 0.213.0

> The review is advisory and makes no code changes.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review, dependency audit

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | low | injection | ravintio-zero | `src/ravintio-zero/scripts/reserve-id.mjs` `siblingCounter` reads the counter of each other worktree. It checks `lstat`, the 64-byte cap, and that the real path stays under the worktree. A worktree path with a name that holds control characters reaches only the stderr warning. | Keep the warning text free of raw paths if a later change prints more. | accepted |
| S-002 | low | injection | ravintio-zero | `backlog-slug-check.mjs` prints a folder name from a branch tree or a worktree. The script replaces control characters with spaces before it prints. It also replaces format characters such as U+202E and the line separators. | None. The script uses the same `\p{Cf}` filter as `backlog-uncommitted.mjs`. | mitigated |
| S-003 | low | config | ravintio-zero | `id-collisions.mjs` now passes `--literal-pathspecs` on every git call. A path with glob characters can no longer stage another file. | None. | mitigated |
| S-004 | low | injection | ravintio-zero | `reserve-id.mjs`, `backlog-slug-check.mjs`, and `backlog-uncommitted.mjs` pass `--upload-pack=git-upload-pack` and require `remote.origin.url`. A config `uploadpack` value runs no command. | None. | mitigated |
| S-005 | low | path-traversal | ravintio-zero | `pipeline-wait.mjs` and `initiative-activate.mjs` use `lstat` on `.github/workflows/ravintio.yml`. A link or a file of 64 KB or more fails the wait. | None. | mitigated |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | not applicable | none | low | none |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| Sibling counter is a link to a large file (R-003) | A worktree holds a symlinked `.next-id` | `reserve-id.mjs` | low | low | `lstat`, regular file, at most 64 bytes, real path under the worktree | none |
| Far-ahead sibling counter skips ids (R-002) | A sibling holds a huge number | `reserve-id.mjs` | low | low | The existing width guard ignores a value that does not fit | none |
| Merge queue renumber changes (R-001) | A narrower rewrite leaves an id in a source file | `id-collisions.mjs` | low | medium | The suites 0000485 and 0000748 pass | none |

## Recommendations

None. The code mitigates every finding or the report accepts it.
