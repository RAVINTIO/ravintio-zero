---
title: "Feature Brief - Queue resolves living doc conflicts"
summary: "The queue resolver covers every living doc, so a parallel step merges unaided."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Queue resolves living doc conflicts

**Feature ID:** 0000616-queue-resolves-living-docs

## Business Goal

Parallel steps edit the same living docs. The queue stops on each one that its resolver does not cover. The coordinator then fixes the conflict by hand. This step extends the resolver so those steps merge unaided. Source: backlog entry 0000598.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Resolve more living docs | As the coordinator, I want the queue to resolve conflicts in every living doc, so that a parallel step merges unaided. | must-have | 1 |

## Waves

One wave.
