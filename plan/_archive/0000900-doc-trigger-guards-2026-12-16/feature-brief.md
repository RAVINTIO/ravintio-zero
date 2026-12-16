---
title: "Feature brief: Doc trigger guards"
summary: "Closes two gaps in the ship doc trigger and one in the Ready check."
---
# Doc trigger guards

## Problem

A maintainer can get a passing `ship` result while a triggered doc stays stale. A step reply can also report the wrong PR number.

## Items

1. Entry 0000807: an uncommitted manifest edit or delete removes a doc trigger. `ship` must read the trigger manifests from `HEAD`.
2. Entry 0000808: a changed file with a newline in its name never triggers a doc. The glob matcher must match it.
3. Entry 0000804: a Ready reply can name one PR number while the ready file holds another. The hook must block that reply.

## User stories

- US-001: As a maintainer, I run `ship` and get the doc triggers of the committed manifests, so that local edits hide nothing.
- US-002: As a maintainer, I get a doc trigger for every changed file name, so that no name hides a change.
- US-003: As the coordinator, I read only the confirmed PR number in a Ready reply, so that the hand-off is correct.

## Acceptance criteria

1. Given a committed change that triggers a doc, an uncommitted `update_when: []` edit leaves `ship` at exit 1.
2. In the same state, an uncommitted delete of the manifest leaves `ship` at exit 1.
3. A branch that commits only a file under `src/` with a newline in its name fails `ship` with `NOT updated`.
4. `ship` prints that file name on one line, with the newline escaped.
5. A Ready reply that names a PR number other than the confirmed one gets a block.
6. A Ready reply that names two PR numbers, one of them wrong, gets a block.
7. A Ready reply that names only the confirmed number passes.
