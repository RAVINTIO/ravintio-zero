---
title: "Security Report - 0000885-refused-writes-and-strict-mode"
summary: "Advisory security review of the strict banner change and three rule text edits."
---
# Security Report - 0000885-refused-writes-and-strict-mode

**Skill:** [validate-and-accept](../../ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000885-refused-writes-and-strict-mode
**Version:** 0.213.0

> It is advisory. The review makes no code changes.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review of one hook, and a read of three rule text edits

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | informational | injection | ravintio-zero | `check-orchestrator-presence.mjs` prints the `session_id` and the feature id in the banner. The feature id stays sanitised to `[a-zA-Z0-9\-_.]`. The new `Cause:` text is fixed and holds no file content. | None. | mitigated |
| S-002 | informational | config | ravintio-zero | The change adds no early exit. The one silence is the live suite marker, which stays as before (ADR-0344). The hook exits 0 in every path, as before. | None. | mitigated |
| S-003 | informational | config | ravintio-zero | The new rule `ob-hook-refusal-all-routes` is prose. It adds no check. A `/tmp` heredoc write still passes `gate-write`. The brief defers that block. | Review the block in a later step. | not mitigated, deferred |

## Dependency Audit

No dependency changed.

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|---------------|--------------------|------------|--------|---------------------|-----|
| Ack content injects text into the banner | A crafted ack file | check-orchestrator-presence.mjs | low | medium | The hook prints fixed text for the cause and never the file content | none |
| A subagent writes past a refusal by another route | A `/tmp` heredoc | gate-write.mjs | low | medium | The new rule and the open-stop check in subagent prompts | `/tmp` stays an allowed folder in a step session (deferred) |

## Top actions before production

- None. The unmitigated item S-003 is informational and deferred in the brief.

Risk register cross-reference: R-002 and R-004 hold, because the banner prints fixed text and adds no quiet path. R-001 and R-003 hold, because the impact suites pass.
