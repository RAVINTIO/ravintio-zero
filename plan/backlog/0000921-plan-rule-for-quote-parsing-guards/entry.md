---
title: "Backlog Entry: 0000921 - Plan rule for guards that parse shell quotes"
summary: "A guard change that reads quotes needs a bypass list of quote forms, which the plan rule does not ask for."
status: "open"
priority: "medium"
theme: "guards"
---
# Backlog Entry: 0000921 - Plan rule for guards that parse shell quotes

**Source feature:** 0000886-guard-advice-and-hook-false-positives

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-15

---

## Problem

Step 10 added a quote scanner to `block-forced-add.mjs`. The plan listed separator forms for the bypass list, as rule `plan-guard-bypass-separators` asks. It listed no quote form. The P3 security review found that an ANSI-C quote with an escaped closing quote ended a span early and hid a command substitution. The guard passed a call that it blocked before.

## Suggested Action

Add a sentence to rule `plan-guard-bypass-list` in the plan skill. A guard change that reads or removes quoted text lists the quote forms in its bypass list. The forms are single, double, ` Each form gets one criterion.

## Observable condition

The plan rule names the quote forms, and a suite reads the rule text.

## Why Deferred

The step builds entries 0000766, 0000779, 0000682, and 0000683. A plan rule edit is outside its scope.
`, `$"`, an escaped quote, and an unterminated quote. Each form gets one criterion.

## Observable condition

The plan rule names the quote forms, and a suite reads the rule text.

## Why Deferred

The step builds entries 0000766, 0000779, 0000682, and 0000683. A plan rule edit is outside its scope.
