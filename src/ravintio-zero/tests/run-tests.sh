#!/usr/bin/env bash
# Test runner for ravintio-zero tests
# Usage: bash ravintio-zero/tests/run-tests.sh [suite ...]
#   With no suite, every suite runs. A suite is a file name, regression/{name}, or a path (0000744).
# Environment:
#   RAVINTIO_SUITE_TIMEOUT=<s>  seconds each suite may run, default 1800 (0000744 ADR-0388)
#   RAVINTIO_TIMEOUT_NO_PERL=1  run with no time limit, as on a machine with no perl
#   RAVINTIO_PWSH=<path>        PowerShell 7 program to run .ps1 suites (default: pwsh)
#   RAVINTIO_REQUIRE_PWSH=1     fail the run when pwsh is missing (0000036 ADR-002)
#   RAVINTIO_PREFLIGHT_ONLY=1   check for stray files, run no suite, and exit
#   RAVINTIO_TEST_QUIET=1       hide PASS lines and banners, keep every failure and the summary
#   RAVINTIO_SHARD=i/n          run only shard i of n of the suites (0000409 ADR-0284),
#                               split by the weights in shard-weights.tsv (ADR-0413)
#
# Under the totals the runner lists each failed suite by file name, in quiet mode too (0000358).
#
# The runner removes every RAVINTIO_ variable from the environment of each suite (0000315), so a
# suite gives the same result in any session. The initiative driver sets RAVINTIO_INITIATIVE_STEP
# in every step session, and the hooks read it. The runner also unsets RAVINTIO_INITIATIVE_ROOT,
# RAVINTIO_INITIATIVE_CONTROL, and RAVINTIO_INITIATIVE_QUEUE before any suite runs, so a fixture stub never writes
# into the live control folder of the step that runs the tests (0000621). A suite that needs a variable sets it for its own
# call. The runner sets RAVINTIO_TEMP_PATH_LIMIT=4096 for each suite, because fixture repos sit in a long
# temp path (0000583). Three variables pass through: RAVINTIO_PWSH, RAVINTIO_TIMING_FILE, and RAVINTIO_TEST_QUIET. The
# last one only changes how much a suite prints, and assert.sh reads it. A suite that starts a
# nested runner unsets it first.
#
# The runner also compares tracked and untracked files before the first suite and after the last.
# If a suite changes one, the run fails and names the path. Ignored files are not compared.

set -uo pipefail
unset RAVINTIO_INITIATIVE_STEP RAVINTIO_INITIATIVE_ROOT RAVINTIO_INITIATIVE_CONTROL RAVINTIO_INITIATIVE_QUEUE

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REGRESSION_DIR="$SCRIPT_DIR/regression"
PWSH="${RAVINTIO_PWSH:-pwsh}"

# ── Arguments and time limit (0000744) ───────────────────────────────────────
#
# Every suite name and the limit are checked here, so a bad request runs nothing.
SUITE_LIMIT="${RAVINTIO_SUITE_TIMEOUT:-1800}"
if ! [[ "$SUITE_LIMIT" =~ ^[1-9][0-9]{0,5}$ ]]; then
  echo "RAVINTIO_SUITE_TIMEOUT must be a whole number of seconds from 1, not '$SUITE_LIMIT'"
  exit 2
fi

NAMED=$#
NAMED_FEATURE=()
NAMED_REGRESSION=()
if [ "$NAMED" -gt 0 ] && [ -n "${RAVINTIO_SHARD:-}" ]; then
  echo "RAVINTIO_SHARD cannot be set when you name suites"
  exit 2
fi
for arg in "$@"; do
  case "$arg" in
    regression/*) file="$SCRIPT_DIR/$arg"; [ -f "$file" ] || file="$arg" ;;
    */*) file="$arg" ;;
    *) file="$SCRIPT_DIR/$arg"; [ -f "$file" ] || file="$REGRESSION_DIR/$arg" ;;
  esac
  base="$(basename "$file")"
  parent="$(dirname "$file")"
  case "$base" in test-*.sh|test-*.ps1) ;; *) parent="" ;; esac
  if [ -f "$file" ] && [ -n "$parent" ] && [ "$parent" -ef "$SCRIPT_DIR" ]; then
    NAMED_FEATURE+=("$SCRIPT_DIR/$base")
  elif [ -f "$file" ] && [ -n "$parent" ] && [ "$parent" -ef "$REGRESSION_DIR" ]; then
    NAMED_REGRESSION+=("$REGRESSION_DIR/$base")
  else
    echo "No such suite in $SCRIPT_DIR: $arg"
    exit 2
  fi
done

# Runs its arguments for at most $1 seconds (0000744 ADR-0388). At the limit it ends the command
# and its child processes and exits 124. A command that exits 124 by itself exits 1 instead.
LIMIT_PL='
use strict; use warnings;
my $limit = shift @ARGV;
my $pid = fork();
defined $pid or die "fork: $!\n";
if (!$pid) { exec { $ARGV[0] } @ARGV; exit 127 }
my $late = 0;
$SIG{ALRM} = sub {
  $late = 1;
  my %kids;
  for (`ps -A -o pid= -o ppid=`) { my ($p, $pp) = split; push @{ $kids{$pp} }, $p }
  my @tree = ($pid);
  for (my $i = 0; $i < @tree; $i++) { push @tree, @{ $kids{ $tree[$i] } || [] } }
  kill "TERM", @tree;
  sleep 2;
  kill "KILL", @tree;
};
alarm $limit;
my $status;
while (1) {
  my $got = waitpid($pid, 0);
  if ($got == $pid) { $status = $?; last }
  die "waitpid: $!\n" unless $!{EINTR};
}
alarm 0;
exit 124 if $late;
my $code = $status & 127 ? 128 + ($status & 127) : $status >> 8;
exit($code == 124 ? 1 : $code);
'
HAVE_PERL=1
if [ "${RAVINTIO_TIMEOUT_NO_PERL:-0}" = "1" ] || ! command -v perl >/dev/null 2>&1; then
  HAVE_PERL=0
fi

# Every exported RAVINTIO_ variable except the three that pass through is removed for each suite.
CLEAR_ARGS=()
while IFS= read -r name; do
  [ -n "$name" ] || continue
  case "$name" in
    RAVINTIO_PWSH|RAVINTIO_TIMING_FILE|RAVINTIO_TEST_QUIET) ;;
    *) CLEAR_ARGS+=(-u "$name") ;;
  esac
done <<< "$(compgen -e | grep '^RAVINTIO_' || true)"

# Git isolation (0000462, ADR-0303): each suite sees a global git config that refuses to guess an
# identity, so a commit with no identity fails here as it does on a CI runner.
source "$SCRIPT_DIR/helpers/git-isolation.sh"
isolate_git_env
exit_on_signal
trap remove_git_isolation EXIT

# Prints one "path<TAB>hash" line per modified, deleted, or untracked file. Fails outside a git repository.
snapshot_tree() {
  local top f
  top="$(git -C "$SCRIPT_DIR" rev-parse --show-toplevel 2>/dev/null)" || return 1
  git -C "$top" ls-files -z -m -o --exclude-standard | while IFS= read -r -d '' f; do
    if [ -e "$top/$f" ] || [ -L "$top/$f" ]; then
      printf '%s\t%s\n' "$f" "$(git -C "$top" hash-object -- "$f" 2>/dev/null || echo unreadable)"
    else
      printf '%s\tdeleted\n' "$f"
    fi
  done | LC_ALL=C sort
}

# Prints the sorted paths under .claude/skills/ of the repository (0000381 REQ-001). The folder is
# ignored by git, so the tree snapshot cannot see it. A suite that empties it fails the run.
skills_listing() {
  local top
  top="$(git -C "$SCRIPT_DIR" rev-parse --show-toplevel 2>/dev/null)" || return 0
  [ -d "$top/.claude/skills" ] || return 0
  (cd "$top" && find .claude/skills -mindepth 1 -print 2>/dev/null | LC_ALL=C sort)
}

# Marks a live run (0000548 ADR-0344). The strict hook stays quiet for a step session while the
# marker names a live process, so an ack prompt cannot change a tracked file mid-run. The runner
# writes it before the first snapshot and removes it on exit. The marker is git-ignored.
SUITE_MARKER=""
SUITE_TOP="$(git -C "$SCRIPT_DIR" rev-parse --show-toplevel 2>/dev/null)" || SUITE_TOP=""
# A live marker of another runner stays as it is, and this runner then removes nothing.
if [ -n "$SUITE_TOP" ] && [ -d "$SUITE_TOP/plan" ] && [ ! -L "$SUITE_TOP/plan" ] && [ ! -L "$SUITE_TOP/plan/.suite-running" ] \
  && ! kill -0 "$(cat "$SUITE_TOP/plan/.suite-running" 2>/dev/null)" 2>/dev/null; then
  if printf '%s\n' "$$" > "$SUITE_TOP/plan/.suite-running" 2>/dev/null; then
    SUITE_MARKER="$SUITE_TOP/plan/.suite-running"
  fi
fi
remove_suite_marker() { [ -z "$SUITE_MARKER" ] || rm -f "$SUITE_MARKER"; }

# Private temp folder (0000583 ADR-0352): every suite gets TMPDIR set to a folder that only this run
# owns. It sits under RAVINTIO_STEP_TMP when that variable names an existing folder (0000614). Claude
# Code's Bash tool replaces TMPDIR, so a step session passes its folder in that variable. Otherwise it
# sits under the caller's TMPDIR, or under the system default when none is set. The runner sets
# GIT_CEILING_DIRECTORIES to the folder, so a suite that expects a folder outside a git repository
# sees none, also when the folder sits inside a worktree. The runner removes only the folder it made,
# and never a path by name in a shared folder.
if [ -n "${RAVINTIO_STEP_TMP:-}" ] && [ -d "$RAVINTIO_STEP_TMP" ]; then
  RUN_TMP="$(mktemp -d "${RAVINTIO_STEP_TMP%/}/ravintio_run_XXXXXX" 2>/dev/null)" || RUN_TMP=""
else
  RUN_TMP="$(mktemp -d -t ravintio_run_XXXXXX 2>/dev/null)" || RUN_TMP=""
fi
if [ -n "$RUN_TMP" ]; then
  export TMPDIR="$RUN_TMP"
  export GIT_CEILING_DIRECTORIES="$RUN_TMP"
fi
remove_run_tmp() { [ -z "$RUN_TMP" ] || rm -rf "$RUN_TMP"; }
trap 'remove_suite_marker; remove_run_tmp; remove_git_isolation' EXIT

SKILLS_BEFORE="$(skills_listing)"
TREE_BEFORE=""
TREE_CHECK=0
if TREE_BEFORE="$(snapshot_tree)"; then TREE_CHECK=1; fi

TOTAL_PASS=0
TOTAL_FAIL=0
PS_SKIPPED=0
FAILED_SUITES=()
TIMED_OUT=()

# ── Pre-flight: every file under tests/ is a suite or a known non-suite ──────
#
# A suite is test-*.sh or test-*.ps1 directly in tests/ or tests/regression/.
# Any other file the runner would skip without a word, which is how a
# misnamed suite once went unrun for a whole release (backlog 0000084). So
# each one is named here, and the run fails (0000036 ADR-001). A new helper or
# data file needs an entry in this list.
KNOWN_NON_SUITES=(
  "README.md"                              # how to run the tests
  "e2e/codex-setup-e2e.sh"                # on-demand Codex test with model calls, never run by the runner (0000640)
  "run-tests.sh"                           # this runner
  "run-tests.ps1"                          # the PowerShell-only runner (0000036 ADR-002)
  "shard-weights.tsv"                      # suite seconds that run-tests.sh splits by (ADR-0413)
  "shard-weights-windows.tsv"              # suite seconds that run-tests.ps1 splits by (ADR-0413)
  "test-gate-write-windows.mjs"            # called by test-gate-write-windows.sh
  "helpers/gate-write-harness.mjs"         # shared harness for the 0000164 gate-write suites
  "test-0000164-req-001-gate-write-outside-project.mjs"  # called by the req-001 .sh suite
  "test-0000164-req-002-gate-write-documented-scope.mjs" # called by the req-002 .sh suite
  "test-0000164-req-006-gate-write-symlink-cases.mjs"    # called by the req-006 .sh suite
  "test-0000393-req-001-gate-write-shell.mjs"            # called by the 0000393 req-001 .sh suite
  "test-0000661-req-001-gate-write-bare-root-file.mjs"   # called by the 0000661 req-001 .sh suite
  "test-0000661-req-002-gate-write-path-after-cd.mjs"    # called by the 0000661 req-002 .sh suite
  "test-0000842-req-011-016-gate-write-worktree.mjs"     # called by the 0000842 req-011 to req-016 .sh suite
  "helpers/docs-fixture.mjs"                              # shared fixture for the 0000644 docs suites
  "helpers/process-trace.mjs"                             # trace helper that the 0000753 suite calls
  "fixtures/how-zero-works-trace.tsv"       # the step trace that test-0000753 checks
  "test-0000644-req-001-manifests-and-structure.mjs"      # called by the 0000644 req-001 .sh suite
  "test-0000644-req-002-history-and-sentence-rules.mjs"   # called by the 0000644 req-002 .sh suite
  "test-0000644-req-003-write-hook.mjs"                   # called by the 0000644 req-003 .sh suite
  "test-0000644-req-004-ship-checks.mjs"                  # called by the 0000644 req-004 .sh suite
  "test-0000643-req-005-gate-write-subshell.mjs"          # called by the 0000643 req-005 .sh suite
  "test-0000750-req-001-003-weakened-manifest.mjs"        # called by the 0000750 .sh suite
  "test-0000900-req-001-002-ship-committed-manifests.mjs"  # called by the 0000900 req-001 .sh suite
  "regression/test-gate-write-windows.mjs" # the regression copy of the same
  "regression/regression-manifest.json"    # the promoted-suite list
  "regression/.gitkeep"                    # keeps the folder in git
  "brand-guard-allowlist.txt"              # the brand guard allowlist, read by pre-push and the CI brand test (0000394)
  "helpers/anchor-conversions.txt"         # the ledger of suites that read rules by anchor, read by the 0000579 guard suite
  "helpers/assert.sh"                      # Bash assert helpers
  "helpers/git-isolation.sh"               # isolate_git_env, the runner's git config isolation (0000462)
  "helpers/timeout.sh"                    # with_timeout, the portable time limit (0000380)
  "helpers/version.sh"                     # version comparison for the 0000160 req-004 and 0000164 req-011 suites
  "helpers/driver-args.sh"                 # claude arguments the driver passes, for the driver suites (0000354 REQ-004)
  "helpers/scheduler-fixture.sh"           # git repo and stub fixtures for the concurrent driver suites (0000379)
  "helpers/sandbox-serial.sh"           # serial-driver fixture for the 0000621 step sandbox suites
  "helpers/unguarded-jobs.sh"              # lists workflow jobs with no guard and no marker (0000355 REQ-003)
  "helpers/queue-archive.sh"             # queue archive helper for the merge queue suites
  "helpers/pipeline-wait-stub.sh"          # stub pipeline wait for the queue suites (0000880)
  "helpers/scratch-repo.sh"                # scratch repo helper for units and suites (0000886)
  "helpers/eval-pack.sh"                   # stub pack for the eval runner suites (0000903)
  "helpers/assert.ps1"                     # PowerShell assert helpers (0000036 ADR-002)
  "helpers/setup-workspace.ps1"            # temporary projects for the setup.ps1 suites
  "fixtures/0000038-hook-filter/README.md"              # what the 0000038 fixtures hold
  "fixtures/0000038-hook-filter/settings-before.json"  # planted settings.json for the 0000038 suites
  "fixtures/0000038-hook-filter/expected-after.txt"    # hook commands after one setup run
  "fixtures/0000039-setup-hardening/README.md"                # what the 0000039 fixtures hold
  "fixtures/0000039-setup-hardening/invalid-settings.json"    # invalid JSON with a planted value (0000039 req-001)
  "fixtures/0000039-setup-hardening/single-object-hooks.json" # single-object hooks values (0000039 req-002)
  "fixtures/0000039-setup-hardening/deep-settings.json"       # a value nested 15 levels deep (0000039 req-003)
  "fixtures/0000151-orchestrator-skill-base.md"               # orchestrator SKILL.md at the base commit (0000151 req-011)
  "fixtures/0000243-resume-detection-base.md"                 # the Resume Detection section before 0000243 (0000243 req-005)
  "fixtures/0000387-mermaid-no-diagram/README.md"             # what the 0000387 fixture holds
  "fixtures/0000387-mermaid-no-diagram/criteria.md"           # a Mermaid criterion in a repo with no diagram (0000387 req-003)
)

is_known_file() {
  local rel="$1" dir base known
  dir="$(dirname "$rel")"
  base="$(basename "$rel")"
  [ "$base" = ".DS_Store" ] && return 0        # macOS Finder metadata
  if [ "$dir" = "." ] || [ "$dir" = "regression" ]; then
    case "$base" in test-*.sh|test-*.ps1) return 0 ;; esac
  fi
  for known in "${KNOWN_NON_SUITES[@]}"; do
    [ "$rel" = "$known" ] && return 0
  done
  return 1
}

UNDISCOVERED=0
while IFS= read -r file; do
  [ -n "$file" ] || continue
  rel="${file#"$SCRIPT_DIR"/}"
  if ! is_known_file "$rel"; then
    echo "Undiscovered file: $rel"
    UNDISCOVERED=$((UNDISCOVERED + 1))
  fi
done <<< "$(find "$SCRIPT_DIR" \( -type f -o -type l \) | LC_ALL=C sort)"

if [ "${RAVINTIO_PREFLIGHT_ONLY:-0}" = "1" ]; then
  [ "$UNDISCOVERED" -eq 0 ]
  exit $?
fi

# ── Shard (0000409) ───────────────────────────────────────────────────────────
#
# RAVINTIO_SHARD=i/n runs only shard i of n. CI runs each shard as its own job. Unset, every
# suite runs. Suites are numbered from 0 in run order, feature suites then regression suites.
# assign_shard places them from heaviest to lightest, each on the shard with the least total
# (0000902 ADR-0413). With no weights file every suite weighs the same, so suite k runs in
# shard k mod n plus 1.
SHARD_I=1
SHARD_N=1
if [ -n "${RAVINTIO_SHARD:-}" ]; then
  if [[ "$RAVINTIO_SHARD" =~ ^([0-9]+)/([0-9]+)$ ]] && [ "${BASH_REMATCH[2]}" -ge 1 ] \
    && [ "${BASH_REMATCH[1]}" -ge 1 ] && [ "${BASH_REMATCH[1]}" -le "${BASH_REMATCH[2]}" ]; then
    SHARD_I="${BASH_REMATCH[1]}"
    SHARD_N="${BASH_REMATCH[2]}"
    echo "Shard $SHARD_I of $SHARD_N"
  else
    echo "RAVINTIO_SHARD must be i/n with 1 <= i <= n, not '$RAVINTIO_SHARD'"
    exit 2
  fi
fi
SUITE_INDEX=0

# assign_shard reads one suite path a line and prints the numbers of the suites in this shard.
# A weights line is a suite name and whole seconds. "default" covers a suite with no line.
assign_shard() {
  awk -v wf="$SCRIPT_DIR/shard-weights.tsv" '
    BEGIN {
      dflt = 1
      while ((getline line < wf) > 0) {
        sub(/\r$/, "", line)
        if (length(line) > 200 || split(line, f, /[ \t]+/) != 2) continue
        if (f[1] !~ /^[A-Za-z0-9._-]+$/ || f[2] !~ /^[1-9][0-9]*$/ || length(f[2]) > 5) continue
        if (f[1] == "default") dflt = f[2]; else weight[f[1]] = f[2]
      }
    }
    { name = $0; sub(/.*\//, "", name); print ((name in weight) ? weight[name] : dflt), NR - 1 }
  ' | LC_ALL=C sort -k1,1nr -k2,2n | awk -v n="$SHARD_N" -v want="$SHARD_I" '
    {
      best = 1
      for (s = 2; s <= n; s++) if (load[s] + 0 < load[best] + 0) best = s
      load[best] += $1
      if (best == want) print $2
    }'
}

# Returns 0 when the next suite in run order belongs to this shard.
in_shard() {
  local k=$SUITE_INDEX
  SUITE_INDEX=$((SUITE_INDEX + 1))
  case "$SHARD_SUITES" in *" $k "*) return 0 ;; esac
  return 1
}

HAVE_PWSH=0
command -v "$PWSH" >/dev/null 2>&1 && HAVE_PWSH=1

if [ "$HAVE_PERL" -eq 0 ]; then
  echo "perl not available: suites run with no time limit"
elif [ "${RAVINTIO_TEST_QUIET:-0}" != "1" ]; then
  echo "Time limit: $SUITE_LIMIT s for each suite"
fi

# Runs one suite and prints its name. Returns 0 on pass, 1 on fail, 2 when a
# PowerShell suite can't run because pwsh is missing, and 3 when the suite passes
# its time limit. With RAVINTIO_TEST_QUIET=1 the output of a passing suite is
# dropped, and a failing suite prints its output with its name once (0000151
# req-008). Quiet output goes to a file, so a process that outlives its suite
# can't hold the runner (0000744).
run_one() {
  local file="$1" quiet_file quiet_out code name
  name="$(basename "$file")"
  if [ "${RAVINTIO_TEST_QUIET:-0}" = "1" ]; then
    case "$file" in
      *.ps1) [ "$HAVE_PWSH" -eq 0 ] && return 2 ;;
    esac
    quiet_file="$(mktemp "${TMPDIR:-/tmp}/ravintio-suite.XXXXXX")" || quiet_file=""
    if [ -z "$quiet_file" ]; then
      echo "mktemp gave no file for the output of $name"
      return 1
    fi
    run_suite_body "$file" >>"$quiet_file" 2>&1
    code=$?
    quiet_out="$(cat "$quiet_file")"
    rm -f "$quiet_file"
    if [ "$code" -ne 0 ]; then
      case "$quiet_out" in
        *"--- $name ---"*) ;;
        *) echo ""; echo "--- $name ---" ;;
      esac
      printf '%s\n' "$quiet_out"
    fi
    suite_result "$code" "$name"
    return
  fi
  echo ""
  echo "--- $name ---"
  case "$file" in
    *.ps1)
      if [ "$HAVE_PWSH" -eq 0 ]; then
        echo "  SKIP: pwsh not found"
        return 2
      fi
      ;;
  esac
  run_suite_body "$file"
  suite_result "$?" "$name"
}

# Maps the exit code of a suite to the result of run_one. Only 0 is a pass.
suite_result() {
  case "$1" in
    0) return 0 ;;
    124) echo "Suite passed its time limit of $SUITE_LIMIT s: $2"; return 3 ;;
    *) return 1 ;;
  esac
}

# Exits 124 only when the suite passes its time limit.
run_suite_body() {
  local cmd code
  case "$1" in
    *.ps1) cmd=("$PWSH" -NoProfile -File "$1") ;;
    *) cmd=(bash "$1") ;;
  esac
  cmd=(env ${CLEAR_ARGS[@]+"${CLEAR_ARGS[@]}"} RAVINTIO_TEMP_PATH_LIMIT=4096 "${cmd[@]}")
  if [ "$HAVE_PERL" -eq 1 ]; then
    perl -e "$LIMIT_PL" "$SUITE_LIMIT" "${cmd[@]}"
    return
  fi
  "${cmd[@]}"
  code=$?
  [ "$code" -eq 124 ] && code=1
  return "$code"
}

run_suite() {
  run_one "$1"
  case $? in
    0) TOTAL_PASS=$((TOTAL_PASS + 1)) ;;
    2) PS_SKIPPED=$((PS_SKIPPED + 1)) ;;
    3) TOTAL_FAIL=$((TOTAL_FAIL + 1)); FAILED_SUITES+=("$(basename "$1")"); TIMED_OUT+=("$(basename "$1")") ;;
    *) TOTAL_FAIL=$((TOTAL_FAIL + 1)); FAILED_SUITES+=("$(basename "$1")") ;;
  esac
}

# Every test-*.sh and test-*.ps1 in this directory is discovered and run
# automatically. No suite needs to be registered by hand (backlog 0000004:
# hardcoded list silently skipped 5 of 14 suites, including this feature's own).
# A named run takes only the suites in the arguments (0000744).
if [ "$NAMED" -gt 0 ]; then
  FEATURE_TESTS=(${NAMED_FEATURE[@]+"${NAMED_FEATURE[@]}"})
else
  FEATURE_TESTS=("$SCRIPT_DIR"/test-*.sh "$SCRIPT_DIR"/test-*.ps1)
fi
REGRESSION_TESTS=()
if [ "$NAMED" -gt 0 ]; then
  REGRESSION_TESTS=(${NAMED_REGRESSION[@]+"${NAMED_REGRESSION[@]}"})
else
  for regression_test in "$REGRESSION_DIR"/test-*.sh "$REGRESSION_DIR"/test-*.ps1; do
    [ -e "$regression_test" ] && REGRESSION_TESTS+=("$regression_test")
  done
fi

ORDERED=()
for suite in ${FEATURE_TESTS[@]+"${FEATURE_TESTS[@]}"} ${REGRESSION_TESTS[@]+"${REGRESSION_TESTS[@]}"}; do
  [ -e "$suite" ] && ORDERED+=("$suite")
done
SHARD_SUITES=" "
if [ "${#ORDERED[@]}" -gt 0 ]; then
  # A failed split would leave the shard empty and green, so it stops the run.
  if ! picked="$(printf '%s\n' "${ORDERED[@]}" | assign_shard)"; then
    echo "The shard split failed"
    exit 2
  fi
  SHARD_SUITES=" $(printf '%s' "$picked" | tr '\n' ' ') "
fi

for suite in ${FEATURE_TESTS[@]+"${FEATURE_TESTS[@]}"}; do
  [ -e "$suite" ] || continue
  in_shard || continue
  run_suite "$suite"
done

# ── Regression Suite ──────────────────────────────────────────────────────────

REGRESSION_PASS=0
REGRESSION_FAIL=0

echo ""
echo "=== Regression Suite ==="

if [ "${#REGRESSION_TESTS[@]}" -eq 0 ]; then
  if [ "$NAMED" -gt 0 ]; then echo "  No regression suite named."; else echo "  No regression tests yet."; fi
else
  for regression_test in "${REGRESSION_TESTS[@]}"; do
    in_shard || continue
    run_one "$regression_test"
    case $? in
      0) REGRESSION_PASS=$((REGRESSION_PASS + 1)) ;;
      2) PS_SKIPPED=$((PS_SKIPPED + 1)) ;;
      3) REGRESSION_FAIL=$((REGRESSION_FAIL + 1)); FAILED_SUITES+=("regression/$(basename "$regression_test")"); TIMED_OUT+=("regression/$(basename "$regression_test")") ;;
      *) REGRESSION_FAIL=$((REGRESSION_FAIL + 1)); FAILED_SUITES+=("regression/$(basename "$regression_test")") ;;
    esac
  done
fi

# ── Tree check ────────────────────────────────────────────────────────────────

TREE_CHANGED=0
if [ "$TREE_CHECK" -eq 1 ]; then
  TREE_AFTER="$(snapshot_tree)"
  if [ "$TREE_BEFORE" != "$TREE_AFTER" ]; then
    echo ""
    while IFS= read -r path; do
      [ -n "$path" ] || continue
      echo "Tree changed during the run: $path"
      TREE_CHANGED=$((TREE_CHANGED + 1))
    done <<< "$(comm -3 <(printf '%s\n' "$TREE_BEFORE") <(printf '%s\n' "$TREE_AFTER") | sed 's/^[[:space:]]*//' | cut -f1 | LC_ALL=C sort -u)"
  fi
fi

SKILLS_CHANGED=0
SKILLS_AFTER="$(skills_listing)"
if [ "$SKILLS_BEFORE" != "$SKILLS_AFTER" ]; then
  echo ""
  while IFS= read -r path; do
    [ -n "$path" ] || continue
    echo "Skills changed during the run: $path"
    SKILLS_CHANGED=$((SKILLS_CHANGED + 1))
  done <<< "$(comm -3 <(printf '%s\n' "$SKILLS_BEFORE") <(printf '%s\n' "$SKILLS_AFTER") | sed 's/^[[:space:]]*//' | LC_ALL=C sort -u)"
fi

# ── Summary ───────────────────────────────────────────────────────────────────

echo ""
echo "================================"
echo "Feature suites:    $TOTAL_PASS passed, $TOTAL_FAIL failed."
echo "Regression suite:  $REGRESSION_PASS passed, $REGRESSION_FAIL failed."
if [ "${#FAILED_SUITES[@]}" -gt 0 ]; then
  echo "Failed suites:"
  for failed_suite in "${FAILED_SUITES[@]}"; do echo "  $failed_suite"; done
fi
if [ "${#TIMED_OUT[@]}" -gt 0 ]; then
  echo "Timed out suites:"
  for late_suite in "${TIMED_OUT[@]}"; do echo "  $late_suite"; done
fi
if [ "$PS_SKIPPED" -gt 0 ]; then
  echo "Skipped $PS_SKIPPED PowerShell suites: pwsh not found"
fi
if [ "$TREE_CHANGED" -gt 0 ]; then
  echo "Changed paths:     $TREE_CHANGED (named above)"
fi
if [ "$SKILLS_CHANGED" -gt 0 ]; then
  echo "Changed skills:    $SKILLS_CHANGED (named above)"
fi
if [ "$UNDISCOVERED" -gt 0 ]; then
  echo "Undiscovered files: $UNDISCOVERED (named above)"
fi
echo "================================"

PS_REQUIRED_FAIL=0
if [ "$PS_SKIPPED" -gt 0 ] && [ "${RAVINTIO_REQUIRE_PWSH:-0}" = "1" ]; then
  echo "RAVINTIO_REQUIRE_PWSH=1, so the skipped PowerShell suites fail the run."
  PS_REQUIRED_FAIL=1
fi

if [ "$TOTAL_FAIL" -eq 0 ] && [ "$REGRESSION_FAIL" -eq 0 ] && [ "$UNDISCOVERED" -eq 0 ] && [ "$TREE_CHANGED" -eq 0 ] && [ "$SKILLS_CHANGED" -eq 0 ] && [ "$PS_REQUIRED_FAIL" -eq 0 ]; then
  echo "All tests passed."
  exit 0
else
  echo "One or more tests failed."
  exit 1
fi
