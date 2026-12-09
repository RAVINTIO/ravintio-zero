---
title: "Security report - 0000735-watcher-relays-every-event"
summary: "Security review of the watcher fix. Overall risk is low."
status: "active"
version: "0.1.0"
---
# Security Report - 0000735-watcher-relays-every-event

**Skill:** [validate-and-accept](../../../ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000735-watcher-relays-every-event
**Version:** 0.190.0 (planned)

> The review is advisory and makes no code changes. A human must review each finding before action.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** `ravintio-zero`
**Review Scope:** code review, dependency audit, threat model

- The review found no critical, high, or medium finding.
- The branch adds no dependency and no credential.
- The new archive read refuses symlinks, and the chart's feature id never becomes part of a path.
- The diff is `origin/initiative/0000733-high-and-medium-backlog...HEAD` for `ravintio-zero/scripts` and `ravintio-zero/tests`.

## Findings

All script lines refer to `ravintio-zero/scripts/initiative-watch.mjs`.

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | low | injection | ravintio-zero | Line 335 keeps control characters from build log text, and line 146 writes them unchanged. A probe passed `ESC`, `BEL`, a lone `CR`, and a C1 byte to stdout. They can rewrite the terminal title or hide the line prefix. The same applies to output from lines 503, 519, 571, and 587. Commit subjects at line 532 are also raw. Origin: older than this branch. The branch widens reach to inserted lines and to archived logs in step worktrees. | Strip C0, C1, `DEL`, and bidirectional controls inside `out`. | open |
| S-002 | low | injection | ravintio-zero | Line 339 treats any line that holds `Complete:` as an event. Line 519 relays up to 494 characters of it to the coordinator, which is an agent. A step that copies hostile text into its log can pass instructions on. Origin: older than this branch for appended lines. The branch adds inserted and archived lines. | Treat event text as untrusted data in the coordinator skill. Consider a match on the phase prefix and a shorter cut. | open |
| S-003 | low | config | ravintio-zero | Lines 207, 227, and 513 check or read a log, then read it again. If ship moves the log between the calls, `ENOENT` ends the watcher. A directory named `build-log.md` also ends it with `EISDIR`, as a probe showed. By code reading, a FIFO at that path stops all output. Origin: older than this branch. Line 244 adds the archive scan to the concurrent path, so more reads can fail. Backlog entry 0000754 covers the move. | Treat a failed read as a missing log. Read regular files only. | open |
| S-004 | informational | config | ravintio-zero | Lines 501 and 502 keep one record for each log heading, and lines 354 and 517 keep every event text. The watcher never drops them. Line 500 does not cut the heading. A changed heading also prints every event in that log again. No cap limits events for each pass. Origin: this branch adds the records. A run with a 2 MB log and 200 new events stayed under 140 MB of resident memory. | Accept for a run of one initiative. Add a cap if logs become untrusted or large. | accepted |
| S-005 | informational | config | ravintio-zero | Line 353 never lowers a count. If a step restarts with a fresh log and writes the same stop text, the watcher can stay silent. Line 517 keeps the record by step number. Origin: this branch. Risk A-001 records the assumption. | Keep a timestamp or attempt number in repeated stop lines. | accepted |
| S-006 | informational | data-exposure | ravintio-zero | Lines 503, 519, and 571 relay build log text with no redaction. A secret in a log line reaches the coordinator. Origin: older than this branch. Line 247 adds archived logs of the same feature as a source. | Keep secrets out of build logs. | accepted |
| S-007 | informational | injection | ravintio-zero | Line 509 takes the feature id from the chart without the `FEATURE_ID` shape check. Line 221 uses it only as a name prefix, so it cannot leave the archive folder. A probe with `../../..` read nothing. Origin: the concurrent use is new in this branch. | Optionally require the `FEATURE_ID` shape before the scan. | accepted |
| S-008 | informational | data-exposure | ravintio-zero | Lines 201 and 207 check for a symlink and then read. A process that swaps the path between the calls can pass the check. A hard link also passes. Origin: older than this branch, and the new read at line 247 inherits it. Such a process already runs as the same user. | Accept. | accepted |

### Checked with no finding

- **Path traversal:** line 240 builds the worktree path from a step number that line 284 validates.
- **Symlinks:** probes refused a linked step worktree, `plan/_archive` folder, and archived `build-log.md`. The suite covers a linked archive folder at line 408.
- **Arguments:** line 164 limits `--poll-ms` to a positive integer of at most six digits.
- **Credentials:** a pattern search of the pack diff found none.
- **Tests:** `ravintio-zero/tests/test-0000735-req-001-watcher-events.sh` writes under a `mktemp` folder, which line 20 checks. It stops only the watcher process that it starts.

## Risk Register Check

| Risk | Result | Evidence |
|------|--------|----------|
| R-001 reworded old line prints again | Not mitigated in code, as accepted | Line 353 compares exact text, so new text prints. |
| R-002 live suite fails on a slow runner | Mitigated, with one exception | Line 116 of the suite applies the 60 second bound. Line 240 lowers it to 10 seconds for one case. |
| R-003 archive read follows a symlink | Mitigated | Line 242 checks each worktree path part. Lines 215, 223, 226, and 247 check the archive parts. The race in S-008 remains. |
| A-001 new event differs in text or count | Matches the code | Line 353 skips a copy that does not raise the count. See S-005. |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none | not applicable | none | not applicable | none |

The branch adds no package. Lines 113 to 116 import only Node built-in modules and the local `initiative-chart.mjs`. The review did not audit the Node runtime.

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| Spoofed or hidden watcher lines | Control characters at line 335 | ravintio-zero | low | medium | A clock prefix and a length cut at line 148 | No control character filter |
| Instructions reach the coordinator | Build log text at line 519 | ravintio-zero | low | medium | The event prefix names the step | No marking as untrusted text |
| Read outside the worktree | Symlink at line 246 | ravintio-zero | low | medium | Symlink refusal at line 196 | Race between check and read |
| Watcher stops reporting | Moved or non-regular log at line 513 | ravintio-zero | low | medium | None | No read error handling |

## Recommendations

1. Filter control characters in `out` (S-001).
2. Handle failed and non-regular log reads (S-003, backlog entry 0000754).
3. Tell the coordinator to treat event text as data (S-002).
