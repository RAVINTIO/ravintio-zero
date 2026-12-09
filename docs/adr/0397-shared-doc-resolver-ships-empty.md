---
title: "ADR 397: The shared doc resolver lists only approved docs"
summary: "The resolver for shared docs exists, and no file joins the shared list until the human approves it."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0397 - The shared doc resolver lists only approved docs

**Feature:** 0000840-driver-watcher-report-stops
**Component:** ravintio-zero
**File:** `docs/adr/0397-shared-doc-resolver-ships-empty.md`
**Date:** 2026-12-06

## Context

Step 4's PR conflicted in docs/how-zero-works.md and both component.yml copies, so it stopped for 10 hours. A resolver that accepts more files widens the fail-closed shared file list.

## Decision

A new module resolves a listed doc when both sides add lines and stops on every other hunk. The list SHARED_DOCS shipped empty. The human approves each file before it joins the list, so the step stopped at P3 with a Question: line. On 2026-12-09 the human approved `docs/how-zero-works.md`, `src/ravintio-zero/component.yml`, and `ravintio-zero/component.yml`, and the list now holds them. The list matches a path by exact equality.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Add the three files now | Fixes the repeat conflict | It widens a guard with no approval | The chart decision requires a human stop. The human then approved them. |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | One new module, a three-file list, and suites in shared-files.mjs. |

## Consequences

**Positive:**
- No guard widens without the approval of the human.

**Negative:**
- A repeat conflict still stops a step until the human approves a file.

**Risks:**
- The resolver might keep both sides of a section that should have changed together.

## Related ADRs

[ADR 0302](0302-queue-resolves-shared-file-conflicts.md) set the shared file list.
