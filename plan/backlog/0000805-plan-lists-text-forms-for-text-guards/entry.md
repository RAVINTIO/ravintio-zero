---
title: "Backlog Entry: 0000805 - The plan lists text forms for a guard that matches free text"
summary: "The bypass list rule names command separators only, so a guard on reply text gets no list of its own forms."
status: "open"
priority: "medium"
theme: "plan"
---
# Backlog Entry: 0000805 - The plan lists text forms for a guard that matches free text

**Source feature:** 0000749-hook-rejects-ready-without-file

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

---

## Problem

Rule `plan-guard-bypass-separators` lists the forms that a command tokenizer treats as separators. Feature 0000749 added a guard that matches free text in a reply. Its plan listed separators and wrapping text. It missed marks inside the phrase, spacing, letter case, and marks inside the prefix. Three later passes in P2 each found more forms. The source retrospective is `plan/retrospectives/0000749-hook-rejects-ready-without-file-2026-12-06.md`.

## Suggested Action

Add a rule to `ravintio-plan/references/plan-rules.md` for a guard that matches free text. Its bypass list names at least these forms: Markdown marks between and inside the words, extra or missing spaces, letter case, and a changed prefix. A suite checks that the reference names them.

## Why Deferred

The rule changes the plan skill, which is outside the hooks lane of step 16.
