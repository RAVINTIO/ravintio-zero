---
title: "Changelog: 0000745-late-reply-test-marker"
summary: "The late reply test case orders its write after the first hook read, with no fixed sleep."
status: "active"
version: "0.1.0"
---
# Changelog (0000745-late-reply-test-marker, 5 Dec 2026)

**Feature:** The late-reply test waits on a marker
**Version:** set by the merge queue at merge
**PR:** 322

## What changed

- The late reply case of `test-0000320-req-004-final-reply-prefix.sh` holds no sleep and no background writer.
- A Node preload in the hook process appends the late reply after the first transcript read.
- The preload counts each read in a marker file. The case expects 2 reads.
- A new control case sends no reply. It expects no warning and 5 reads. Five is the read limit of the hook.
- Both pack trees hold the change.
- The tests section of `docs/architecture-overview.md` describes the case.

## Why

The case slept 0.12 seconds and then wrote the reply. Under CI load, the hook stopped reading before that write. The failure stopped the merge queue on PR #292. Backlog entry 0000718 asked for a marker or a bounded poll.

## Deviations

None.

## Validation results

- A clean-clone run of the final tree passed 598 feature suites and 19 regression suites.
- The suite passed 20 runs in a row under a parallel load.
- With the late reply removed, the suite failed 3 assertions in 7 seconds.
- The security review found one informational item and nothing higher.
- The step filed backlog entry 0000789.

## Skipped phases

None.
