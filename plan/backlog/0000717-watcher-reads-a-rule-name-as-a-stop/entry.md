---
title: "Backlog Entry: 0000717 - The watcher reads a rule name as a stop"
summary: "The watcher treats any build-log line that holds the text Blocked: as a stop, so a Decision applied line that names a rule looks like one."
status: "open"
priority: "low"
theme: "initiative-tooling"
---
# Backlog Entry: 0000717 - The watcher reads a rule name as a stop

**Source feature:** claude-code-launcher initiative 0000076

**Source phase:** I-C Run

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-03

---

## Problem

The chart for claude-code-launcher initiative 0000076 held the rule "A step never edits a `Blocked:` line". Each step logged a `Decision applied` line that quoted the rule. `initiative-watch.mjs` matches `/\bBlocked:/` anywhere in a line, near line 305. It relayed those lines as stops, and the coordinator checked each one by hand. Entry 0000687 covers missed events, not false matches.

Source: claude-code-launcher retrospective `plan/retrospectives/0000076-tui-projects-and-colour-initiative-2026-11-30.md`, what slowed the work.

## Suggested Action

Match `Blocked:` only as the status word after a phase prefix, such as `P2 Implement: Blocked:`. A test feeds a `Decision applied` line that quotes `Blocked:` and checks that the watcher relays no stop.

## Why Deferred

The change edits a pack script, which a claude-code-launcher step must not edit.
