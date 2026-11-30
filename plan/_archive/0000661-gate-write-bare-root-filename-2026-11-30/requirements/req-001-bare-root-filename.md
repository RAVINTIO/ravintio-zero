---
title: "Requirement: REQ-001 - bare root filename"
summary: "gate-write accepts a design path with no slash as a file at the repo root."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - bare root filename

**Feature:** 0000661-gate-write-bare-root-filename
**Source:** US-001
**Priority:** must-have

## User Story

As a step agent, I list `product.yml` in the design, so that the hook allows a write to it.

## Functional Requirements
- `extractComponentPaths` keeps an entry with no `/` when it names a plain file name.
- A bare entry matches only the file at the repo root, never a file of that name in a subfolder.
- A bare entry that the design omits still blocks.

## Acceptance Criteria
- [ ] AC-1: listed root file passes
  - Given a design that lists `product.yml` under `## Component Paths`
  - When the hook checks a write to the root `product.yml`
  - Then the hook exits 0
- [ ] AC-2: unlisted root file blocks
  - Given a design that lists `product.yml` and `src/comp`
  - When the hook checks a write to the root `other.yml`
  - Then the hook exits 2
- [ ] AC-3: subfolder file blocks
  - Given a design that lists `product.yml`
  - When the hook checks a write to `plan2/product.yml`
  - Then the hook exits 2

## Dependencies
- None
