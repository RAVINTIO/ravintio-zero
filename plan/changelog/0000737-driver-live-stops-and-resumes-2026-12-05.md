# Changelog (0000737-driver-live-stops-and-resumes, 05 Dec 2026)

**Feature:** The driver keeps live stops and spares resumes
**Version:** set by the merge queue at merge
**PR:** #319

## What changed

- While a step session runs, the driver reads its build log and records an open `Blocked:` or `Question:` line.
- The stop stays live until a later `Resolved:` line, even if the step removes the stop line.
- A new driver reads the record before it runs the step or queues its ready PR.
- A session whose last added line is a `Resolved:` line does not use up a resume. A step gets at most 5 such resumes in one driver run.
- A change to the new module, `step-stops.mjs`, also triggers the restart stop.
- Two new suites in both pack trees
- ADR-0389, and updates to the roadmap standards and living docs
- Backlog entry 0000794 for the status view, and entries 0000795 to 0000801

## Why

A step rewrote its own `Blocked:` line and ran past a chart stop condition. Another step used both resumes on resolved blocks. Backlog entries 0000706 and 0000692 reported the faults.

## Deviations

- The resume rule reads the lines that a session added, because a real build log ends with a summary table.
- `blockIn` moved to the new module, so the module joined the restart watch list.

## Validation results

- Full suite in a clean clone: 595 feature suites and 19 regression suites passed.
- An earlier full run failed 4 `setup.ps1` suites with a PowerShell stack overflow. They passed on a rerun with no change.
- Security review: no critical or high finding. Two medium and four low findings stay open in backlog entry 0000798.
- No hand run of the driver. The human accepted the committed suites instead.
- After the merge of the initiative branch, the 115 suites that name a merged file passed. CI passed on the same commit.

## Skipped phases

None.
