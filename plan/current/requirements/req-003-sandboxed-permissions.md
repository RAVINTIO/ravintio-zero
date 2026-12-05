---
title: "Requirement: REQ-003 - Sandboxed permissions"
summary: "Each brief runs in the Claude Code sandbox with the permissions it needs inside its clone."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Sandboxed permissions

**Feature:** 0000734-eval-scores-own-run
**Source:** US-002
**Priority:** must-have

## User Story

As a maintainer, I run each brief sandboxed with its permissions set, so that it can build inside its clone.

## Functional Requirements

- The runner writes `.claude/settings.local.json` in the clone, with the settings that ADR-0382 lists.
- It passes `--settings`, `--strict-mcp-config`, and `--setting-sources project,local` to the command.
- It writes nothing through a symlink in the clone.

## Acceptance Criteria

- [ ] AC-1: settings in the clone
  - Given any source repo
  - When the brief command starts
  - Then the settings file turns the sandbox on, fails a start with no sandbox, forbids unsandboxed commands, and accepts edits inside the clone only
  - And git lists the file as ignored
- [ ] AC-2: user settings stay out
  - Given any run
  - When the runner builds the command arguments
  - Then they hold `--setting-sources project,local` before your `--claude-args`
- [ ] AC-3: symlink refused
  - Given a source repo that tracks `.claude` as a symlink
  - When the runner prepares the clone
  - Then the brief scores 0 with the note `unsafe clone settings path`, and the command never starts
