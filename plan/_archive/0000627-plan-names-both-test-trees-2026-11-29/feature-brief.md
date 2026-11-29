---
title: "Feature Brief - Plan lists both test trees for a new test"
summary: "Extend the new-test-file cause so the plan lists the src/ravintio-zero/tests/ copy of each new test."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Plan lists both test trees for a new test

**Feature ID:** 0000627-plan-names-both-test-trees

## Business Goal

Two steps wrote a new test to `ravintio-zero/tests/` only. CI failed `sync-installed.mjs --check` with `extra: tests/...`. The check skips during an initiative, so the local suite missed it. The plan's Test impact scan names no source-tree copy. This step adds it.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Source copy of a new test | As a pack maintainer, I want the plan to list the `src/ravintio-zero/tests/` copy of each new test, so that CI does not fail on the sync check. | must-have | 1 |

## Waves

One wave.

## Source

Backlog entries 0000590 and 0000596, pulled in from the step 14 row.

## Scenario Paths

- Happy path: a plan adds a test file and lists both test trees as write targets.
- Error path: a plan omits the copy and the new test fails because the cause text is missing.
