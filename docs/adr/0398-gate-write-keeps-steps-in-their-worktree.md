---
title: "ADR 398: gate-write keeps a step inside its worktree"
summary: "In a step session, gate-write refuses a write whose real path lies outside the worktree and outside a short allowed list."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0398 - gate-write keeps a step inside its worktree

**Feature:** 0000842-docs-current-guards-cover-writes
**Component:** ravintio-zero
**File:** `docs/adr/0398-gate-write-keeps-steps-in-their-worktree.md`
**Date:** 2026-12-09

## Context

Step 7 wrote a build report to the main working tree through an absolute path. `gate-write` passes any target outside the project root, so the write went through. The untracked file then blocked the coordinator's pull.

## Decision

In a step session (`RAVINTIO_INITIATIVE_STEP=1`), `gate-write` exits 2 for a write target whose real path lies outside the worktree. The allowed targets are the step temp folder, the control folder, the system temp folders, and `/dev/`. The rule reads the targets that the hook already reads: the Write and Edit paths, redirects, `tee`, and `sed -i`. A human session keeps today's behaviour. The rule only adds refusals.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Refuse only the main tree | Smaller list of exceptions | Needs the main tree path, which a sibling worktree layout hides | The worktree is the boundary the step knows. |
| Refuse every target outside the worktree with no allowed list | Matches the entry text | Blocks `/dev/null`, scratch files, and the control folder | A step needs those writes. |
| Fix the driver to run steps in a sandbox | Stops every route, including `cp` and scripts | Needs the sandbox on every machine | The driver already offers it as an opt-in. This ADR adds the hook layer. |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | `gate-write.mjs`, its suites, and `hook-enforcement.md` change. |

## Consequences

**Positive:**
- A step cannot write into the main tree through a route that the hook reads.
- The change adds refusals and allows none that the hook refuses today.

**Negative:**
- The hook does not read `cp`, `mv`, `dd`, or a script that writes. Those routes stay open.
- A step that needs a new scratch folder needs a change to the allowed list.

**Risks:**
- A missing allowed folder blocks a legitimate step write. A suite covers each listed folder.

## Related ADRs

- None.

## Supersedes

- None.

## Superseded By

- None.
