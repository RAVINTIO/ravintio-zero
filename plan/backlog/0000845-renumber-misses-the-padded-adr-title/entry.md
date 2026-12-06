---
title: "Backlog Entry: 0000845 - A renumbered ADR keeps its old title number"
summary: "The id collision renumber leaves the old number in a zero-padded ADR frontmatter title."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000845 - A renumbered ADR keeps its old title number

**Source feature:** 0000092-script-renders-the-tui-images (repo claude-code-launcher)

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

---

## Problem

`renumberCollisions` in `ravintio-zero/scripts/id-collisions.mjs` builds its title pattern from `Number(from)`. An ADR title that holds the padded number, such as `title: "ADR 0000037:`, never matches. In the source run, the file name and heading moved to 0000038, and the title kept 0000037. Commit `2917b75` of the source repo shows the result.

## Suggested Action

Match the title number with any count of leading zeros, and keep the padding in the new number. A test renumbers an ADR with a 7-digit title.

## Why Deferred

The fix changes a pack script that the merge queue uses, and the source run builds a script in another repo.
