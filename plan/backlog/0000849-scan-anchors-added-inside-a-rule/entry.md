---
title: "Backlog Entry: 0000849 - Scan anchors added inside a rule"
summary: "The plan scan has no cause for a new anchor that splits the text of an existing anchored rule."
status: "open"
priority: "medium"
theme: "plan"
---
# Backlog Entry: 0000849 - Scan anchors added inside a rule

**Source feature:** 0000753-trace-process-reference

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

---

## Problem

A rule's text runs from its anchor to the next anchor, a blank line, or a heading. The step added an anchor on item 2 of a list that item 1's anchor covered. Item 1's rule text then lost item 2. Two suites that read the rule by `assert_rule` failed in the full run. The `Anchor edit` cause greps for byte caps, setup renders, and ratchets. It does not grep for suites that read the enclosing rule.

## Suggested Action

Extend the `Anchor edit` cause in `skills/ravintio-plan/references/test-impact-causes.md`. If a new anchor sits inside the text of an existing anchored rule, grep `ravintio-zero/tests/` for `assert_rule {enclosing id}` and list each match.

## Why Deferred

The step adds a trace and its anchors. It does not change the plan scan.
