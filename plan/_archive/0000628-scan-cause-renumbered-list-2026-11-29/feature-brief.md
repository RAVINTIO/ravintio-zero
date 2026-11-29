---
title: "Feature Brief - Plan scan cause for a renumbered list"
summary: "Add a Renumbered list cause so the plan greps the tests for pinned list numbers."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Plan scan cause for a renumbered list

**Feature ID:** 0000628-scan-cause-renumbered-list

## Business Goal

A run that renumbers a list breaks suites that pin the old numbers. The Test impact scan has no cause for it, so P2 finds the suites late. This step adds the cause.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Renumbered list cause | As a pack maintainer, I want the plan to grep for pinned list numbers, so that P2 finds no late surprise. | must-have | 1 |

## Waves

One wave.

## Source

Backlog entry 0000594, pulled in from the step 15 row.

## Scenario Paths

- Happy path: a plan that renumbers a list greps for `step {n}`, `^{n}\.`, and fixtures, and lists each match.
- Error path: the cause is missing from the reference, and the new test fails.
