---
title: "Backlog Entry: 0000696 - Console event stream failure test"
summary: "A test that a failing snapshot after the event stream headers ends the response and keeps the console running."
status: "open"
priority: "low"
theme: "initiative"
---
# Backlog Entry: 0000696 - Console event stream failure test

**Source feature:** 0000641-local-web-console

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-30

---

## Problem

`console-server.mjs` writes the event stream headers, then builds a snapshot. P3 found that a failing snapshot reached `send` and threw inside the catch, which could stop the server. The fix ends the response once the headers have gone out. No test covers that path, so a later edit can bring the defect back.

## Suggested Action

Add a test that makes the snapshot fail after the headers. An unreadable `initiative.md` is one way. The test then checks that the console answers the next request.

## Why Deferred

The step fixed the defect and the suites pass. The failure test needs a seam for a failing reader, which is a small design choice of its own.
