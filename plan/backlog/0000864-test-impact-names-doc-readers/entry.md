---
title: "Backlog Entry: 0000864 - Test impact scan names the suites that read a doc"
summary: "A doc rewrite breaks suites that read fixed lines of the doc, and the plan does not list them."
status: "open"
priority: "medium"
theme: "test-impact"
---
# Backlog Entry: 0000864 - Test impact scan names the suites that read a doc

**Source feature:** 0000842-docs-current-guards-cover-writes

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-09

---

## Problem

Step 22 split long paragraphs in `docs/architecture-overview.md`. `test-0000635-req-003-resume-reference.sh` read two lines below a heading and failed. A rule edit also changed a hash in `how-zero-works-trace.tsv`. The plan's test impact scan did not name either suite. The retrospective is `plan/retrospectives/0000842-docs-current-guards-cover-writes-2026-12-09.md`.

## Suggested Action

Add a `Doc rewrite` cause to `skills/ravintio-plan/references/test-impact-causes.md`. It greps the suites for the doc path and for each edited rule anchor in the trace file.

## Why Deferred

The fix edits a plan skill reference and needs its own design decision.
