---
title: "Verification Report - 0000661-gate-write-bare-root-filename"
summary: "Execution evidence for each acceptance criterion."
---
# Verification Report - 0000661-gate-write-bare-root-filename

The agent built a scratch project with a sentinel and a design that lists `product.yml` and `src/comp`. It then ran `ravintio-zero/hooks/enforcement/gate-write.mjs` with JSON on stdin and read the exit code.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Write call for `product.yml` | verified | exit 0 |
| REQ-001 AC-2 | Write call for `other.yml` | verified | exit 2 |
| REQ-001 AC-3 | Write call for `sub/product.yml` | verified | exit 2 |
| REQ-002 AC-1 | Bash `cd src/comp && cat > a.txt` | verified | exit 0 |
| REQ-002 AC-2 | Bash `cd src && cat > a.txt` | verified | exit 2 |
| REQ-002 AC-3 | Bash `cd "$X" && cat > a.txt` | verified | exit 0 |

The agent removed the scratch folder after the run.
