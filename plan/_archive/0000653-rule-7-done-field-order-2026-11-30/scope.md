---
title: "Scope - Rule 7 reads Done fields in any order"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Rule 7 reads Done fields in any order

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000653-rule-7-done-field-order
**Version:** 0.173.0

## In Scope

- Check 7 of `build-log-check.mjs` treats a `Done:` line as inline when `inline` sits in any of its first three fields.
- Check 7 treats a `Done:` line as docs when `docs` sits in any of its first three fields.
- A new finding names a `Done:` line with `inline` outside the tier field or `docs` outside the class field.
- `build-log-mark.mjs Done` refuses an inline or docs unit with no earlier `RED:` and `GREEN:` line.
- `build-log-mark.mjs Done` refuses a class outside `content`, `code`, `test`, `config`, and `docs`.
- The dispatch standard states the early check.
- Both pack trees, `src/ravintio-zero/` and `ravintio-zero/`, carry each change.

## Out of Scope

- A change to any other check in `build-log-check.mjs`.
- A rewrite of archived build logs.

## Deferred

Nothing deferred.
