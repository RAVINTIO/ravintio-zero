---
title: "Backlog Entry: 0000701 - A plan for a guard change lists its bypass cases"
summary: "The P3 security review found two bypass forms in the gate-write subshell fix that the plan and tests never listed."
status: "open"
priority: "medium"
theme: "guards"
---
# Backlog Entry: 0000701 - A plan for a guard change lists its bypass cases

**Source feature:** 0000643-langfuse-skill-evaluation

**Source phase:** P3 Validate

**Deferral source:** postmortem 2026-11-30-guard-fix-widened-two-forms

**Date filed:** 2026-11-30

---

## Problem

Requirement REQ-005 of feature 0000643 changed `gate-write` and stated that the change widens nothing. Its tests covered three subshell forms. The P3 security review then found a `case` pattern and a redirect after `)` that the change now passed or checked in the wrong folder. The fix needed a rework cycle at P3.

## Wanted outcome

- The plan skill asks, for a requirement that changes a guard or a hook, for a list of bypass forms. Each form gets one acceptance criterion.
- The list names, at least, the forms that the tokenizer treats as separators, such as parentheses, `case` patterns, redirects, and brace groups.

## Tests

- A suite checks that the plan skill holds the rule and that the requirement template names the bypass list.

## Why Deferred

The step found the gap at P3 and had no room to change the plan skill.
