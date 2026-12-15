---
title: "Postmortem: 2026-12-15 - The quote skip hid a command substitution"
summary: "A blameless record of why the first quote scanner in block-forced-add passed a call that the guard blocked before."
status: "open"
---
# Postmortem: 2026-12-15 - The quote skip hid a command substitution

> Path: `plan/postmortems/2026-12-15-quote-skip-hid-a-substitution.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** P2 self-correction
**Feature:** 0000886-guard-advice-and-hook-false-positives
**Date:** 2026-12-15

## Summary

The first quote scanner in `block-forced-add.mjs` ended an ANSI-C quote at an escaped quote. A later span then hid a command substitution that adds a variable path. The P3 security review found it before any push, so no merge was at risk.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-15T13:05:07Z | P1 ended. The bypass list held separator, redirect, and brace forms. It held no quote form. | `plan/current/requirements/req-006-quoted-substitution-stays-blocked.md` |
| 2026-12-15T13:10:12Z | The hook unit went GREEN with 16 checks. | `plan/current/build-log.md`, line `GREEN: u-hook` |
| 2026-12-15T13:50:25Z | The full local suite passed with 663 suites. | `plan/current/build-log.md`, line `Tests run: full suite` |
| 2026-12-15T13:52:27Z | The P3 security review logged the bypass. An ANSI-C title had exited 0. | `plan/current/build-log.md`, line `Rework: REQ-005`, and `plan/current/security-report.md`, first finding |
| 2026-12-15T13:52:32Z | The step added the `$'` and `$"` exclusion and REQ-010. | commit `0000886: Fix ANSI-C quote bypass and write P3 reports` |

First missed chance to catch it: the P1 bypass list, which named no quote form.

## 5 whys

1. The hook passed the call because the scanner ended an ANSI-C quote at an escaped quote.
2. The scanner read each `'` as a plain single quote, because the tests held no ANSI-C case.
3. The tests held no such case, because the requirement listed no quote form among its bypass forms.
4. The requirement listed none, because rule `plan-guard-bypass-separators` names separator forms and `gate-write` forms only.
5. No plan rule asks for quote forms when a guard change reads or removes quoted text.

**Gap:** The plan rule for guard bypass forms does not cover a guard that parses quotes.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Exclude a segment that holds `$'` or `$"` from the quote skip, and test it. | done | step 10 | `src/ravintio-zero/hooks/enforcement/block-forced-add.mjs` | REQ-010 AC-1 in `test-0000886-req-005-009-quoted-gh-text.sh` | commit `0000886: Fix ANSI-C quote bypass and write P3 reports` |
| preventive | Add quote forms to the plan rule for guard bypass lists. | filed | pack maintainer | `src/ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | A suite reads the new rule text | 0000921 |
| detective | none, because the P3 security review already found this bypass before any push. | none | none | none | none | none |
