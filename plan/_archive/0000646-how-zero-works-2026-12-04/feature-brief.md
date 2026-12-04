---
title: "Feature Brief - How Zero works process reference"
summary: "One governed reference doc that lists how a feature run and an initiative work."
status: "approved"
version: "0.1.0"
---
# Feature Brief - How Zero works process reference

**Feature ID:** 0000646-how-zero-works

## Business goal

No doc tells a person, step by step, how Zero works. The flow lives across several skills and `roadmap-standards.md`. Source: backlog entry 0000647.

## Wanted outcome

`docs/how-zero-works.md` is a Diátaxis reference doc that a manifest governs.

- It holds two numbered lists and nothing else:
  1. A feature run, from brief to merged PR, P0 to P4.
  2. An initiative, from chart to delivery, I-A to I-E.
- Each step is one sentence that names the actor and what the step produces.
- It states only what Zero does. It holds no history, plans, advice, or reasons.
- The manifest sets a hard limit on steps and words.
- The manifest `update_when` names the orchestrator skill, the phase skills, the initiative skill, and `roadmap-standards.md`.

## Acceptance criteria

- [ ] The doc names each phase, P0 to P4, and each stage, I-A to I-E.
- [ ] The doc has only the two headings that its manifest lists.
- [ ] The doc holds no date, version, feature id, backlog id, ADR id, or `Last updated:` line.
- [ ] The doc holds none of these words: "previously", "now", "new", "no longer", "changed", "since", "will".
- [ ] `docs-check.mjs` passes on the doc.
