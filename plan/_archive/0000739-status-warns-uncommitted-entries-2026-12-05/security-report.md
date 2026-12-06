---
title: "Security Report - 0000739-status-warns-uncommitted-entries"
summary: "Review of the uncommitted entry warning and the renumber helper. No Critical or High finding."
---
# Security Report - The status script warns about uncommitted entries

**Skill:** [validate-and-accept](../../ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000739-status-warns-uncommitted-entries
**Version:** 0.195.0

> It is advisory. The review makes no code changes. All findings require human review before action.

## Summary

**Overall Risk Assessment:** medium
**Components Reviewed:** ravintio-zero
**Review Scope:** code review of `backlog-uncommitted.mjs` and the `initiative-status.mjs` diff by a fresh-context reviewer

The review found no Critical or High fault. The one Medium finding is the same exposure that the 0000738 report accepts for `reserve-id.mjs`. The copies under `src/ravintio-zero/` match the reviewed files byte for byte.

## Findings

The paths below sit under `ravintio-zero/scripts/`.

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | medium | config | ravintio-zero | `backlog-uncommitted.mjs:212` and `:392`: the `--apply` fetch obeys the local `.git/config`. A hostile `uploadpack` value ran a command in a temporary repo. The fetch runs before the script knows of any clash. A clone can't carry this file, but a copied folder can. | Run `--apply` only in repos that you trust. Accept it, as with S-002 of 0000738. | open |
| S-002 | low | config | ravintio-zero | `backlog-uncommitted.mjs:405` and `:343`: the helper reads file text before it reserves ids, and writes that text later. The reservation can wait on the network. An edit from another session in that gap is lost, and Git can't restore it. | Read each file again before the write. If the text changed, stop and name the file. | open |
| S-003 | low | data-exposure | ravintio-zero | `backlog-uncommitted.mjs:234` and `:249`: the preview names folders only. `--apply` rewrites each matching seven digit run in all uncommitted entries, including ignored files. A value such as `v1.0000090` matches. A reference to the merged entry also matches (A-001). | List each file and match count in the preview. Skip ignored files. | open |
| S-004 | low | config | ravintio-zero | `backlog-uncommitted.mjs:322`: a failure after the folder renames leaves old references. A second run finds no clash, so it doesn't finish the rewrite. An interrupt prints no list and can leave a `.tmp-` file. | Print the old and new ids in the failure line. Document the manual repair. | open |
| S-005 | low | injection | ravintio-zero | `backlog-uncommitted.mjs:79`: the filter keeps the bidirectional control `U+202E` and the line separator `U+2028`. Both reached the status output. A folder name can also copy status text on its own warning line. | Replace the Unicode format and separator classes too. Quote the folder name. | open |
| S-006 | low | config | ravintio-zero | `backlog-uncommitted.mjs:214`: if no `origin` remote exists, Git reads `origin` as a path. The fetch ran `upload-pack` on a folder named `origin`. Such a folder can set the origin ref and so the counter. The review found no command run by this route. `reserve-id.mjs:156` has the same fault already, and the 0000738 report doesn't list it. | Before the fetch, require a `remote.origin.url` value. | open |
| S-007 | informational | config | ravintio-zero | `backlog-uncommitted.mjs:108`: the `**Branch:**` pattern slows sharply on a long run of spaces. The pattern alone took 11 seconds on a line with two runs of 80,000 spaces. `initiative-status.mjs:197` passes the chart with no size limit. `reserve-id.mjs:129` has the same pattern, with a 1 MB limit. | Trim the captured text in code, or refuse a long line. | open |
| S-008 | informational | config | ravintio-zero | `backlog-uncommitted.mjs:215`: the 30 second timeout can leave an `ssh` child running. The fetch can also start automatic Git maintenance and the local `reference-transaction` hook. The timeout part matches S-007 of 0000738. | Set `ssh` batch mode. Consider `--no-auto-maintenance`. | open |
| S-009 | informational | config | ravintio-zero | `backlog-uncommitted.mjs:69`: only newer Git versions honour `GIT_NO_LAZY_FETCH`. On an older version, a partial clone could fetch during the status view. The test machine has Git 2.50.1. | State a minimum Git version. | open |

## Checks with no fault

| Area | Result | Evidence |
|------|--------|----------|
| Hostile local config in the status view and the preview | No marker script ran for `fsmonitor`, a clean filter, `textconv`, a pager, or `uploadpack` | reproduced |
| Folder laid out as a bare repo at `plan/backlog/` | No marker script ran in the status view or in `--apply` | reproduced |
| Root with no `.git` entry | The helper stopped with a `Blocked:` line | reproduced |
| Nested repo with its own `fsmonitor` in an entry | The status view ran nothing, and `--apply` refused the folder | reproduced |
| Symlink inside an entry | `--apply` refused it, and the outside file stayed the same | reproduced |
| Argument injection | Git receives an argument array, and the branch pattern has anchors at both ends | code reading |
| Path traversal | Rename sources match `RENAMABLE`, and rewrite paths come from a directory walk with no link followed | code reading |
| Hard link in an entry | The write replaces the file by rename, so it leaves the other link as it was | code reading |
| Credentials | The helper drops fetch errors and prints no remote URL. The status view prints no entry text. | code reading |

## Limits of the reproductions

The `block-forced-add` hook blocked the first reproduction script, because its test repos staged files through shell variables. The reviewer didn't reword it or build commits another way. The later runs used new temporary repos with no commits, and no network.

These items rest on code reading only:

- S-002, S-003, and S-004
- the `reference-transaction` hook and maintenance parts of S-008
- S-009
- the move of the origin ref in S-006

The review didn't run the test suite.

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | not applicable | none | low | none |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| Command run | Tracked content supplies Git config | ravintio-zero | low | high | `.git` entry check and Git guards | none found |
| Command run | A copied folder with a hostile `.git/config` | ravintio-zero | low | high | `protocol.ext.allow=never` | S-001 |
| Loss of uncommitted text | A second session edits during `--apply` | ravintio-zero | low | medium | Temporary file and rename | S-002 |
| Misleading output | A crafted folder name | ravintio-zero | low | low | Control characters become spaces | S-005 |

## Risk register check

| Risk | Result |
|------|--------|
| R-001 | Accepted. The `--apply` fetch reduces it. If the fetch fails, the script warns and continues with the local refs. |
| R-002 | Partly mitigated. The helper writes only with `--apply` and checks links and folder access first. S-002, S-003, and S-004 remain. |
| R-003 | Mitigated for tracked content. The reproductions ran no command. |
| R-004 | Accepted. The review found no security effect. |
| A-001 | Open. S-003 shows that the preview doesn't let you check the rewrites. |

The postmortem of 2026-12-05 concerns Git config from tracked content. The new Git calls apply the guards from that fix and add `core.fsmonitor=false`.

## Recommendations

1. Run `--apply` only in repos that you trust (S-001).
2. Check each file again before the write, and list the rewrites in the preview (S-002, S-003).
3. Require a configured `origin` remote in both scripts (S-006).
4. Widen the output filter (S-005).
