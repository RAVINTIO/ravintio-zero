---
title: "Backlog Entry: 0000874 - input validation asks for a numeric range"
summary: "The requirement template asks for characters and length, and never for the range of a numeric input."
status: "open"
priority: "low"
theme: "templates"
---
# Backlog Entry: 0000874 - input validation asks for a numeric range

**Source feature:** none (human request)

**Source phase:** none (human request)

**Deferral source:** human request

**Date filed:** 2026-12-10

---

## Problem

The `## Input Validation` section of `requirement.template.md` asks for an input source, a character pattern, and a maximum length. It does not ask for the range of a number. A requirement in a consumer repo allowed any positive whole number as a time. A huge value passed the TDD loop and would have broken the JSON output. The P3 security review found it.

## Suggested Action

- The section asks for a lower and an upper bound when the input is a number or a time.
- The test writer covers one value past each bound.

The check: the template holds a line that asks for both bounds.

## Why Deferred

The gap came up in a run in another repo, which cannot edit the pack.
