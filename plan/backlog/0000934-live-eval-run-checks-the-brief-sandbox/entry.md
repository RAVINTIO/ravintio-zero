---
title: "Backlog Entry: 0000934 - A live eval run checks the brief sandbox"
summary: "No live run shows how a real claude applies the sandbox settings, and a brief can read files outside its clone."
status: "open"
priority: "medium"
theme: "eval"
---
# Backlog Entry: 0000934 - A live eval run checks the brief sandbox

**Source feature:** 0000903-eval-clone-isolation

**Source phase:** P0

**Deferral source:** deliberate scope decision

**Date filed:** 2026-12-16

---

## Problem

Stub commands test the isolation in `ravintio-zero/scripts/eval-run.mjs`. No live run shows how a real `claude` applies the sandbox and permission settings in a brief clone. A brief can also read files outside the clone, other than three credential folders.

A brief also gets each `CLAUDE_` variable and each `OTEL_` variable without a Langfuse key. These can hold a parent session socket path or a telemetry token.

## Suggested Action

Run one live eval that tries a write outside the clone and a network call. Record the result in the skill evaluation standard.

## Why Deferred

The live run costs model calls. The initiative 0000876 chart barred a paid run in step 27.
