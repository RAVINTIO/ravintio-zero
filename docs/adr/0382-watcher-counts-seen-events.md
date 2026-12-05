---
title: "ADR 0382: The watcher counts seen event lines"
summary: "The initiative watcher tracks new events by a count of each event text, not by a line position."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0382 - The watcher counts seen event lines

**Feature:** 0000735-watcher-relays-every-event
**Component:** ravintio-zero
**Date:** 2026-12-05

## Context

The watcher remembered how many build log lines it had read and printed only the lines after that count. A build log is not an append-only file. Steps insert lines under a phase block, above `## Summary` or the template comments. Initiative 0000613 lost phase events and a stop this way.

## Decision

The watcher keeps, for each running step, a count of each event text it has seen. The event text is the line without its bullet or heading marks. On each pass it prints each copy above that count. The count never falls. The serial path keeps one such record for each build log heading, which names the feature. The state stays in memory.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Require steps to append at the end of the log | No watcher change | A model writes the log, so no check can rely on it | The miss would return |
| Diff the old and new file text | Exact positions | Needs more code and holds the old text | A count answers the same question |
| Read events from git commits | Survives a worktree removal | Misses lines before a commit | Later than the file |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | `scripts/initiative-watch.mjs` changes how it finds new events |

## Consequences

**Positive:**
- An event prints wherever the step writes it, and a moved or restored log repeats nothing.

**Negative:**
- A line that a step removes and writes again unchanged prints once only.

**Risks:**
- If a step rewords an old event line, the watcher prints it as a new event.

## Related ADRs

- None
