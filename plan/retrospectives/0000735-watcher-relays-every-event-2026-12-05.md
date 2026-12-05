---
title: "Retrospective: 2026-12-05 - watcher relays every event"
summary: "A blameless review of step 2 of initiative 0000733, and the changes it files."
status: "closed"
---
# Retrospective: 2026-12-05 - watcher relays every event

**Mode:** run
**Subject:** 0000735-watcher-relays-every-event
**Date:** 2026-12-05

## Summary

The watcher now prints each event wherever a step writes it. One review rework followed, and CI passed on the first PR run.

## What helped

- The first build log commits of four older steps showed the cause, and the cause differed from the one the entry suggested (`plan/_archive/0000735-watcher-relays-every-event-2026-12-05/discovery.md`).
- The improvement review found a dropped line on the serial path before a merge (build log line `Rework: REQ-001`).
- A read-only run against the live initiative showed the fix on a real log (`plan/_archive/0000735-watcher-relays-every-event-2026-12-05/verification-report.md`).

## What slowed the run

- The baseline suite took about one hour while four steps ran, and P2 waited for it (build log, P2 block).
- `gate-write` blocked two scratch writes under a relative path (build log `Hook block:` lines).
- The longest CI run took 484 seconds against a 420 second threshold (`build-report.md`).

## Keep

- Reproduce a reported miss from real build log commits before the fix (`plan/_archive/0000735-watcher-relays-every-event-2026-12-05/discovery.md`).

## Change

- Print an event only for a line that states one, not for prose that quotes the word (`plan/_archive/0000735-watcher-relays-every-event-2026-12-05/verification-report.md`).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Match event words more tightly | ravintio-zero | ravintio-zero/scripts/initiative-watch.mjs | a suite on real log lines | 0000756 |
| Let step sessions run the baseline sooner | ravintio-zero | the P0 baseline rule | step phase times | 0000668, filed earlier |
| Allow or redirect step scratch paths | ravintio-zero | gate-write or its guidance | a hook suite | 0000669, filed earlier |
| Cut the longest CI run | ravintio-zero | CI shards | workflow metrics | 0000672, filed earlier |
