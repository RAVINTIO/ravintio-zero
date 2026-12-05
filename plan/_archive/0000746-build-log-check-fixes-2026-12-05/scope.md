---
title: "Scope - Build log check fixes"
summary: "What step 13 changes in the build log check and what it leaves alone."
status: "active"
version: "0.1.0"
---
# Scope - Build log check fixes

**Feature:** 0000746-build-log-check-fixes
**Version:** 0.199.0 planned, set by the merge queue

## In Scope

- The commit range of check 13
- A `--unit` mode that runs check 7 for one unit, and the implement rule that runs it
- The 5-second margin and the finding text of check 6
- Their tests and living docs, in both pack trees

## Out of Scope

- The one-minute margins of checks 3, 10, and 13
- A rewrite of archived build logs
- A change to the refusals of `build-log-mark.mjs`

## Deferred

- Nothing deferred.
