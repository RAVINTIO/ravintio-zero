---
title: "Scope - gate-write accepts a bare root filename"
summary: "Defines what this feature delivers and what it leaves out."
status: "active"
version: "0.1.0"
---
# Scope - gate-write accepts a bare root filename

**Feature:** 0000661-gate-write-bare-root-filename
**Version:** 0.182.0

## In Scope

- A design path entry with no `/` matches the file of that name at the repo root.
- A write target in a Bash command resolves against the folder of an earlier `cd` in the same command.
- Tests for both, in both pack trees.
- Updates to the hook header and `hook-enforcement.md`.
- One ADR for the widening.

## Out of Scope

- The sentinel and an artifact in one command. Entries 0000587 and 0000588 cover it.
- A change to the always-permitted prefixes or file names.
- A `cd` whose argument holds an expansion.

## Deferred

Nothing deferred.
