---
title: "Requirement: REQ-012 - Resolver accepts exact paths only"
summary: "The shared doc list matches a repo-relative path exactly, so no near path joins it."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-012 - Resolver accepts exact paths only

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000840-driver-watcher-report-stops
**Source:** US-007
**Priority:** must-have

## User Story

As a coordinator, I want the list to match one exact path, so that no similar path gets resolved without approval. (0000823)

## Functional Requirements
- The resolver tests a conflicted path against the list by exact string equality on the repo-relative path from `git ls-files -u`.
- It never expands a glob, trims a prefix, or folds case.

## Acceptance Criteria
- [ ] AC-1: A suffix does not match
  - Given the list holds `docs/how-zero-works.md` and the conflict is in `docs/how-zero-works.md.bak`
  - When the resolver runs
  - Then it throws and resolves nothing
- [ ] AC-2: A dot-dot segment does not match
  - Given a conflicted path `docs/../docs/how-zero-works.md`
  - When the resolver runs
  - Then it throws and resolves nothing
- [ ] AC-3: A case variant does not match
  - Given a conflicted path `Docs/How-Zero-Works.md`
  - When the resolver runs
  - Then it throws and resolves nothing

## Bypass forms

| Form | Acceptance criterion |
|------|----------------------|
| Parentheses, such as a subshell | Not read by the resolver. It reads git index stages and never a command. |
| `case` pattern | Not read by the resolver. It reads git index stages and never a command. |
| Redirect | Not read by the resolver. It reads git index stages and never a command. |
| Brace group | Not read by the resolver. It reads git index stages and never a command. |
| Path suffix | AC-1 |
| Dot-dot segment | AC-2 |
| Case variant | AC-3 |

## Dependencies
- REQ-013 holds the list.
