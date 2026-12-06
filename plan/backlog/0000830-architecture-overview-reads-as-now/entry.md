---
title: "Backlog Entry: 0000830 - The architecture overview reads as the current state"
summary: "Each step adds sentences to docs/architecture-overview.md. Some paragraphs run to several hundred words, and a few lines describe history."
status: "open"
priority: "medium"
theme: "docs"
---
# Backlog Entry: 0000830 - The architecture overview reads as the current state

**Source feature:** 0000733-high-and-medium-backlog

**Source phase:** I-C Run

**Deferral source:** coordinator finding on 2026-12-05, initiative 0000733

---

## Problem

Steps add sentences to `docs/architecture-overview.md` and seldom rewrite a section. Several paragraphs hold several hundred words in one block. Some lines describe history, such as "Three suites that once failed in a clean clone now pass". The manifest puts history out of scope.

## Wanted outcome

- One pass rewrites the doc as the current state, split into short sections.
- The manifest sets a paragraph word limit, and `docs-check.mjs check` enforces it.
- `docs-check.mjs check` flags history words such as "once", "used to", and "no longer".

## Tests

- A suite checks the paragraph limit on a fixture.
- A suite checks the history-word rule on a fixture.

## Why Deferred

The coordinator found it while answering a question about living docs.
