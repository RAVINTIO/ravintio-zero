---
title: "Backlog Entry: 0000938 - Setup writes garbled characters into feature-structure.md"
summary: "The tree drawings that setup.sh writes hold broken characters."
status: "open"
priority: "low"
theme: "setup"
---
# Backlog Entry: 0000938 - Setup writes garbled characters into feature-structure.md

**Source feature:** 0000904-codex-setup-in-a-fresh-project

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-16

---

## Problem

The `plan/feature-structure.md` text in `setup.sh` holds broken characters in its tree drawings. A search for `Â` matches 28 lines. A new user sees them in their first repo.

## Suggested Action

Replace the drawings with plain ASCII trees in `setup.sh` and `setup.ps1`. Add a suite that rejects a broken character in setup output.

## Why Deferred

Backlog entry 0000845 asks only for a passing prose check.
