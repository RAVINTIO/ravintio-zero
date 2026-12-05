---
title: "Verification Report - The runner runs named suites"
summary: "What the step ran to check each acceptance criterion, and what it saw."
status: "active"
version: "0.1.0"
---
# Verification Report - The runner runs named suites

## What ran

- The real runner from the repo root, with two real suites named
- The real runner with a limit of 3 seconds on the new runner suite
- The real runner with a name that matches no suite
- The full suite in a clean clone, with the new runner and its default limit
- The new suite `test-0000744-req-001-003-named-suites.sh`, which runs the real runner over fixture folders

## Criteria

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1: named suites run alone | Named one feature suite and one regression suite | verified | Exit 0, with 1 feature pass and 1 regression pass. The fixture case compares the probe values with a full run. |
| REQ-001 AC-2: a bad request runs nothing | Named `test-nope.sh`. The fixture covers the shard case | verified | Exit 2 and `No such suite` |
| REQ-001 AC-3: the skill names the command | The skill text suite reads the rule | verified for the rule text | The installed copy under `.claude/` keeps the old text until setup runs |
| REQ-002 AC-1: a late suite fails with its name | Limit of 3 seconds on a real suite, and the fixture in both modes | verified | Exit 1, the time limit line, and both lists name the suite |
| REQ-002 AC-2: the child processes stop | Fixture with a child and an orphan | verified | The child no longer ran, and the runner ended without the orphan |
| REQ-002 AC-3: a bad value stops the run | Fixture with unset, `0`, `abc`, and `-1` | verified | 1800 when unset, and exit 2 for each bad value |
| REQ-003 AC-1: exit 0 after the limit still fails | Fixture suite that traps `TERM` | verified | Failed and listed as timed out |
| REQ-003 AC-2: other failures are not timeouts | Fixture with exit 124, exit 2, and a signal | verified | Three failures, no timeout list, no skip |
| REQ-003 AC-3: the fallback keeps the exit code | Fixture with `RAVINTIO_TIMEOUT_NO_PERL=1` | verified | One warning, one pass, one failure |
| NFR-001: the limit adds under 1 second | Not timed on its own | not-verifiable | The added work for a suite is one `perl` start. A loaded machine hides a difference that small. |
| NFR-002: the default leaves a wide margin | Full run with the default limit | verified | No suite reached the limit while four steps ran suites on the same machine |

## Coverage

| Requirement | Test |
|-------------|------|
| REQ-001 AC-1 and AC-2, REQ-002, REQ-003 | `test-0000744-req-001-003-named-suites.sh` |
| REQ-001 AC-3 | `test-0000744-req-001-skill-text.sh` |
