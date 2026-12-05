# Changelog (0000737-driver-live-stops-and-resumes, 05 Dec 2026)

**Feature:** The driver keeps live stops and spares resumes
**Version:** set by the merge queue at merge
**PR:** not raised yet

## What changed

- While a step session runs, the driver reads its build log and records an open `Blocked:` or `Question:` line.
- The stop stays live until a later `Resolved:` line, even if the step removes the stop line.
- A new driver reads the record before it runs the step or queues its ready PR.
- A session whose last added line is a `Resolved:` line does not use up a resume. A step gets at most 5 such resumes in one driver run.
- A change to the new module, `step-stops.mjs`, also triggers the restart stop.
- Two new suites in both pack trees
- ADR-0385, and updates to the roadmap standards and living docs
- Backlog entry 0000775 for the status view

## Why

A step rewrote its own `Blocked:` line and ran past a chart stop condition. Another step used both resumes on resolved blocks. Backlog entries 0000706 and 0000692 reported the faults.

## Deviations

- The resume rule reads the lines that a session added, because a real build log ends with a summary table.
- `blockIn` moved to the new module, so the module joined the restart watch list.

## Validation results

Not run yet.

## Skipped phases

None.
