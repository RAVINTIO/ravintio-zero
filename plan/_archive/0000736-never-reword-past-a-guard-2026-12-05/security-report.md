---
title: "Security Report - A step never rewords a command past a guard"
summary: "Security review of the hook block rule text."
status: "active"
version: "0.1.0"
---
# Security Report - A step never rewords a command past a guard

**Feature:** 0000736-never-reword-past-a-guard
**Version:** 0.190.0

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** `ravintio-zero`
**Review Scope:** code review of pack text and test suites

The change edits Markdown and Bash suites. No file under `hooks/` changes.

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | medium | config | ravintio-zero | `hook-enforcement.md` let a block message name a route. The `gate-write` message names a design edit, so a step could widen its own scope. | State that a route never edits a confirmed design, a hook, or a setting. | mitigated |
| S-002 | low | config | ravintio-zero | Rule `rm-shell-guards` in `roadmap-standards.md` tells the coordinator to put a guarded command form in a script. | Narrow the advice, as backlog entry 0000766 asks. | open |
| S-003 | low | config | ravintio-zero | The rule is an instruction only. No hook detects a reworded command. | Keep the fail-closed hooks and auto mode. | accepted |

## Dependency Audit

The change adds no package.

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| A step evades a guard | It rewords a blocked command | ravintio-zero | low | high | The new rule, auto mode, and the hooks | No detection by a hook |

## Risk register check

| Risk | State |
|------|-------|
| R-001 | mitigated by the route rule |
| R-002 | open, entry 0000766 |
| R-003 | closed: the skill holds 8951 of 9000 bytes |
| R-004 | accepted |

## Recommendations

1. Pick up backlog entry 0000766.
