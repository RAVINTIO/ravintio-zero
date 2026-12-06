---
title: "Backlog Entry: 0000829 - The about page names the current feature and date"
summary: "The merge queue updates the version in docs/about.md, but the last feature and date fields stay as they were on 2026-11-07."
status: "open"
priority: "medium"
theme: "docs"
---
# Backlog Entry: 0000829 - The about page names the current feature and date

**Source feature:** 0000733-high-and-medium-backlog

**Source phase:** I-C Run

**Deferral source:** coordinator finding on 2026-12-05, initiative 0000733

---

## Problem

On 2026-12-05, `docs/about.md` read version `0.198.0`. Its `Last feature` field read `0000378-merge-time-versioning`, and its `Updated` field read `7 Nov 2026`. The merge queue writes the version through `version-files.mjs`, and no script writes the other two fields.

## Wanted outcome

- The merge queue writes the step's feature id and the merge date to `docs/about.md` with the version, in the frontmatter and the table.
- The date uses the form 2026-12-05.

## Tests

- A suite runs the version write on a fixture and checks all three fields.

## Why Deferred

The coordinator found it while answering a question about living docs.
