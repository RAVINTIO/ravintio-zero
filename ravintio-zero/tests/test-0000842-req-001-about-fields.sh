#!/usr/bin/env bash
# Tests for feature 0000842-docs-current-guards-cover-writes, req-001: the version write also sets
# the last feature id and the merge date in docs/about.md, and the merge queue passes both.
# Each case builds a fixture repo in a temp dir. The merge queue case uses a fake `gh` shim.

set -uo pipefail
export MQ_POLL_MS=20

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
source "$SCRIPT_DIR/helpers/queue-archive.sh"

VTOOL="$SCRIPT_DIR/../scripts/version-files.mjs"
MQTOOL="$SCRIPT_DIR/../scripts/merge-queue.mjs"
DOCS_CHECK="$SCRIPT_DIR/../scripts/docs-check.mjs"
REPO="$(repo_root)"
WORK="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/t0000842-about.XXXXXX")"
trap 'rm -rf "$WORK"' EXIT

export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null

# make_fixture NAME: an about page with an old version, feature id, and date, plus two manifests.
make_fixture() {
  local d="$WORK/$1"
  mkdir -p "$d/docs/manifest" "$d/ravintio-zero"
  cat > "$d/docs/about.md" <<'EOF2'
---
version: "0.57.0"
feature: "0000001-demo"
updated: "7 Nov 2026"
---
# About

| Field | Value |
|-------|-------|
| Version | `0.57.0` |
| Last feature | `0000001-demo` |
| Updated | `7 Nov 2026` |

## What this is

A demo product.
EOF2
  printf '# product\nid: demo\nversion: "0.57.0"\nversionPolicy: "explicit"\n' > "$d/product.yml"
  printf '# component\nid: demo\nname: Demo\nversion: "0.57.0"\nowner: me\n' > "$d/ravintio-zero/component.yml"
  printf 'docs/about.md\nproduct.yml\nravintio-zero/component.yml\n' > "$d/list.txt"
  cp "$REPO/docs/manifest/manifest.schema.json" "$REPO/docs/manifest/about.md.yml" "$REPO/docs/manifest/README.md" "$d/docs/manifest/"
}

vrun() { OUT="$(node "$VTOOL" "$@" 2>&1)"; CODE=$?; }

# AC-1: front matter and table hold all three values
make_fixture ac1
vrun set 0.58.0 --feature 0000842-docs-current-guards-cover-writes --date 2026-12-05 --root "$WORK/ac1" --list "$WORK/ac1/list.txt"
assert_equals "0" "$CODE" "REQ-001 AC-1: set with a feature id and a date exits 0 ($OUT)"
ABOUT="$(cat "$WORK/ac1/docs/about.md")"
assert_contains 'version: "0.58.0"' "$ABOUT" "REQ-001 AC-1: front matter holds the version"
assert_contains 'feature: "0000842-docs-current-guards-cover-writes"' "$ABOUT" "REQ-001 AC-1: front matter holds the feature id with its quotes"
assert_contains 'updated: "2026-12-05"' "$ABOUT" "REQ-001 AC-1: front matter holds the date with its quotes"
assert_contains '| Version | `0.58.0` |' "$ABOUT" "REQ-001 AC-1: the table holds the version"
assert_contains '| Last feature | `0000842-docs-current-guards-cover-writes` |' "$ABOUT" "REQ-001 AC-1: the table holds the feature id in code font"
assert_contains '| Updated | `2026-12-05` |' "$ABOUT" "REQ-001 AC-1: the table holds the date in code font"
assert_not_contains "0000001-demo" "$ABOUT" "REQ-001 AC-1: no old feature id remains"
assert_not_contains "7 Nov 2026" "$ABOUT" "REQ-001 AC-1: no old date remains"
assert_contains "A demo product." "$ABOUT" "REQ-001 AC-1: the body is untouched"

# An unquoted front matter value stays unquoted.
make_fixture unq
sed -i.bak -e 's/^feature: .*/feature: 0000001-demo/' -e 's/^updated: .*/updated: 2026-01-01/' "$WORK/unq/docs/about.md"
vrun set 0.58.0 --feature 0000842-x --date 2026-12-05 --root "$WORK/unq" --list "$WORK/unq/list.txt"
assert_contains "feature: 0000842-x" "$(cat "$WORK/unq/docs/about.md")" "REQ-001: an unquoted feature value stays unquoted"
assert_contains "updated: 2026-12-05" "$(cat "$WORK/unq/docs/about.md")" "REQ-001: an unquoted date value stays unquoted"

# AC-2: a file with no feature or updated field changes in its version only
assert_equals '# product
id: demo
version: "0.58.0"
versionPolicy: "explicit"' "$(cat "$WORK/ac1/product.yml")" "REQ-001 AC-2: product.yml changes in its version only"
assert_equals '# component
id: demo
name: Demo
version: "0.58.0"
owner: me' "$(cat "$WORK/ac1/ravintio-zero/component.yml")" "REQ-001 AC-2: component.yml changes in its version only"

# A product.yml that holds a feature line keeps it: only the about page names the last feature.
make_fixture prod
printf 'id: demo\nversion: "0.57.0"\nfeature: "0000001-demo"\n' > "$WORK/prod/product.yml"
vrun set 0.58.0 --feature 0000842-x --date 2026-12-05 --root "$WORK/prod" --list "$WORK/prod/list.txt"
assert_equals 'id: demo
version: "0.58.0"
feature: "0000001-demo"' "$(cat "$WORK/prod/product.yml")" "REQ-001 AC-2: a product.yml feature line stays as it was"

# Without the options the write keeps the feature and date.
make_fixture plain
vrun set 0.58.0 --root "$WORK/plain" --list "$WORK/plain/list.txt"
assert_contains '| Last feature | `0000001-demo` |' "$(cat "$WORK/plain/docs/about.md")" "REQ-001: no options leaves the feature row"
assert_contains 'updated: "7 Nov 2026"' "$(cat "$WORK/plain/docs/about.md")" "REQ-001: no options leaves the updated line"

# Bad input changes nothing.
for bad in "--feature 0000842-x --date 2026-13-45" "--feature 0000842-x --date 5-12-2026" "--feature BadId --date 2026-12-05" "--feature 842-x --date 2026-12-05" "--feature 0000842-x" "--date 2026-12-05"; do
  make_fixture bad
  # shellcheck disable=SC2086
  vrun set 0.58.0 $bad --root "$WORK/bad" --list "$WORK/bad/list.txt"
  assert_equals "1" "$CODE" "REQ-001: set exits 1 for: $bad"
  assert_contains 'version: "0.57.0"' "$(cat "$WORK/bad/product.yml")" "REQ-001: files stay unchanged for: $bad"
done

# AC-3: the written page passes the docs check
node "$DOCS_CHECK" check --root "$WORK/ac1" > "$WORK/check.log" 2>&1
assert_equals "0" "$?" "REQ-001 AC-3: docs-check passes on the written page ($(head -c 300 "$WORK/check.log"))"

# ---------------------------------------------------------------- merge queue passes both values
write_gh_shim() {
  cat > "$1" <<'SHIM'
#!/usr/bin/env bash
D="$FAKE_GH_DIR"
echo "$*" >> "$D/calls.log"
[ "$1" = "pr" ] || exit 2
sub="$2"; k="$3"
case "$sub" in
  view)
    if [[ "$*" == *mergeCommit* ]]; then
      printf '{"mergeCommit":{"oid":"%s"}}\n' "$(cat "$D/pr-$k.merge")"
    elif [[ "$*" == *headRefOid* ]]; then
      printf '{"headRefOid":"%s","mergeable":"MERGEABLE","mergeStateStatus":"CLEAN"}\n' \
        "$(git --git-dir "$FAKE_REMOTE" rev-parse "refs/heads/$(cat "$D/pr-$k.head")" 2>/dev/null)"
    else
      printf '{"title":"%s","headRefName":"%s","baseRefName":"%s"}\n' \
        "$(cat "$D/pr-$k.title")" "$(cat "$D/pr-$k.head")" "$(cat "$D/pr-$k.base")"
    fi ;;
  checks) echo '[{"name":"unit-tests","bucket":"pass"}]'; exit 0 ;;
  merge)
    head="$(cat "$D/pr-$k.head")"; base="$(cat "$D/pr-$k.base")"
    t="$(mktemp -d)"
    git clone -q --branch "$base" "$FAKE_REMOTE" "$t/c" || exit 1
    cd "$t/c" || exit 1
    git merge --squash "origin/$head" >/dev/null || exit 1
    git commit -q -m "$(cat "$D/pr-$k.title")" || exit 1
    git rev-parse HEAD > "$D/pr-$k.merge"
    git push -q origin "$base" || exit 1
    git push -q origin --delete "$head" || exit 1
    rm -rf "$t" ;;
  *) exit 2 ;;
esac
SHIM
  chmod +x "$1"
}

CHART_REL="plan/current-initiative/initiative.md"
W="$WORK/mq"; REMOTE="$W/remote.git"; CLONE="$W/clone"; FAKE_GH_DIR="$W/gh"
mkdir -p "$FAKE_GH_DIR"
git init -q --bare -b main "$REMOTE"
git clone -q "$REMOTE" "$CLONE" 2>/dev/null
(
  cd "$CLONE" || exit 1
  git checkout -q -b initiative/x
  mkdir -p docs ravintio-zero plan/current-initiative
  printf -- '---\nversion: "0.57.0"\nfeature: "0000001-demo"\nupdated: "7 Nov 2026"\n---\n# About\n\n| Version | `0.57.0` |\n| Last feature | `0000001-demo` |\n| Updated | `7 Nov 2026` |\n' > docs/about.md
  printf 'id: demo\nversion: "0.57.0"\n' > product.yml
  printf 'id: demo\nversion: "0.57.0"\n' > ravintio-zero/component.yml
  cat > "$CHART_REL" <<'CHART'
# Initiative: demo

**Status:** active
**Position:** 1

## Steps

| Step | Feature id | Title | Backlog entries | Bump | Version | Status |
|------|------------|-------|-----------------|------|---------|--------|
| 1 | 0000401-first-thing | First thing | 0000001 | minor | | pending |
| 2 | 0000402-second-thing | Second thing | 0000002 | minor | | pending |

## Notes

Closing text.
CHART
  git add -A && git commit -q -m "base" && git push -q origin initiative/x
  git checkout -q -b feat/s2 initiative/x
  echo "step 2" > step-2.txt
  add_step_archive 2
  git add -A && git commit -q -m "feat: step 2" && git push -q origin feat/s2
  git checkout -q initiative/x
) >/dev/null 2>&1
write_gh_shim "$W/gh-bin"
echo "0000402: Second thing" > "$FAKE_GH_DIR/pr-12.title"
echo "feat/s2" > "$FAKE_GH_DIR/pr-12.head"
echo "initiative/x" > "$FAKE_GH_DIR/pr-12.base"

DAY_BEFORE="$(date -u +%Y-%m-%d)"
OUT="$(GH_BIN="$W/gh-bin" FAKE_GH_DIR="$FAKE_GH_DIR" FAKE_REMOTE="$REMOTE" node "$MQTOOL" run --step 2 --pr 12 --root "$CLONE" 2>&1)"
CODE=$?
DAY_AFTER="$(date -u +%Y-%m-%d)"
assert_equals "0" "$CODE" "REQ-001: the merge queue run exits 0 ($OUT)"
BASE_ABOUT="$(git --git-dir="$REMOTE" show initiative/x:docs/about.md 2>/dev/null)"
assert_contains 'feature: "0000402-second-thing"' "$BASE_ABOUT" "REQ-001: the queue writes the step feature id to the front matter"
assert_contains '| Last feature | `0000402-second-thing` |' "$BASE_ABOUT" "REQ-001: the queue writes the step feature id to the table"
DATE_WRITTEN="$(printf '%s\n' "$BASE_ABOUT" | sed -n 's/^updated: "\(.*\)"$/\1/p')"
case "$DATE_WRITTEN" in
  "$DAY_BEFORE"|"$DAY_AFTER") assert_equals "ok" "ok" "REQ-001: the queue writes today's UTC date ($DATE_WRITTEN)" ;;
  *) assert_equals "$DAY_BEFORE" "$DATE_WRITTEN" "REQ-001: the queue writes today's UTC date" ;;
esac
assert_contains "| Updated | \`$DATE_WRITTEN\` |" "$BASE_ABOUT" "REQ-001: the table date matches the front matter date"
assert_not_contains "0000001-demo" "$BASE_ABOUT" "REQ-001: the queue leaves no old feature id"

print_summary
