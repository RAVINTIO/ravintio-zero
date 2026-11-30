# Verification Report - 0000639-grep-q-pipefail-check

## What ran

The agent ran the style test on the real tests folder and on a scratch copy of the folder outside the repo. It also ran each of the 64 edited suites solo on the base commit and on the change, in two scratch repos. The full suite ran in a clean clone of `HEAD`.

## Criteria

| Criterion | Method | Outcome | Observation |
|-----------|--------|---------|-------------|
| REQ-001 AC-1: new hit fails | CLI: copy `tests/`, add a suite with `set -uo pipefail` and `printf x \| grep -q x`, run the style test | verified | The test failed and printed `test-zz-planted.sh:2: printf x \| grep -q x`. |
| REQ-001 AC-2: safe forms pass | Suite `test-0000639-req-001-grep-q-pipefail-style.sh` | verified | The planted folder with `grep -q` on a file, a redirect, and a suite with no `pipefail` lists no hit. The same scratch copy with a redirect form passed 5 of 5. |
| REQ-001 AC-3: stale row fails | Same suite | verified | A row with no matching line printed `stale: bad.sh: printf y \| grep -q y`. |
| REQ-002 AC-1: no unreviewed hit | Same suite on both trees | verified | The scan lists no hit in `src/ravintio-zero/tests/` or `ravintio-zero/tests/`. |
| REQ-002 AC-2: same result | CLI: each of 64 suites on the base commit and on the change | verified | 64 of 64 gave the same `Results:` line and the same `FAIL` lines. |
| REQ-002 AC-3: trees match | CLI: `sync-installed.mjs --check` | verified | Exit 0. |
| NFR-001: run time | CLI: `time` on the style test | verified | 1.6 seconds. |
