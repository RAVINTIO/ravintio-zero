#!/usr/bin/env bash
# Scratch repo helper (0000886 REQ-002, ADR-0409).
#
# Usage: scratch-repo.sh {dir} {file...}
#
# Builds a throwaway git repo for a unit or a suite. It creates {dir}, runs git init,
# writes each named file, adds the files by literal name, and makes one commit.
#
# {dir} is an absolute path with no .. segment. It must not exist or must be empty, and
# it must not be a symlink. Its real parent folder must sit under the scratch root:
# $RAVINTIO_STEP_TMP, or $TMPDIR when the first is unset. Each file name is relative,
# holds no .., and does not start with -.
#
# The helper never passes a force flag and never reads or writes a repo outside {dir}.
# It clears GIT_DIR, GIT_WORK_TREE, and GIT_INDEX_FILE, and it uses isolate_git_env, so
# no user identity or inherited repo reaches git.
#
# Exit codes: 0 = repo built, 2 = refused (one line on stderr, nothing written).

set -uo pipefail

die() {
  printf 'scratch-repo: %s\n' "$1" >&2
  exit 2
}

[ "$#" -ge 2 ] || die "usage: scratch-repo.sh {dir} {file...}"
dir="$1"
shift

case "$dir" in
  /*) ;;
  *) die "the folder must be an absolute path" ;;
esac
case "/$dir/" in
  */../*) die "the folder must hold no .. segment" ;;
esac
[ ! -L "$dir" ] || die "the folder must not be a symlink"

root="${RAVINTIO_STEP_TMP:-${TMPDIR:-}}"
[ -n "$root" ] && [ -d "$root" ] || die "no scratch root: set RAVINTIO_STEP_TMP or TMPDIR"
real_root="$(cd "$root" && pwd -P)"
parent="$(dirname "$dir")"
[ -d "$parent" ] || die "the parent folder does not exist"
real_parent="$(cd "$parent" && pwd -P)"
case "$real_parent/" in
  "$real_root"/*) ;;
  *) die "the folder must sit under the scratch root" ;;
esac

if [ -e "$dir" ]; then
  [ -d "$dir" ] && [ -z "$(ls -A "$dir")" ] || die "the folder must not exist or must be empty"
fi

for name in "$@"; do
  case "$name" in
    "" | /* | -*) die "each file name must be relative and must not start with -" ;;
  esac
  case "/$name/" in
    */../*) die "each file name must hold no .. segment" ;;
  esac
done

unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/git-isolation.sh"
isolate_git_env
trap remove_git_isolation EXIT

mkdir -p "$dir" || die "cannot create the folder"
git -C "$dir" init -q || die "git init failed"
for name in "$@"; do
  mkdir -p "$dir/$(dirname "$name")"
  printf '%s\n' "$name" > "$dir/$name"
done
git -C "$dir" add -- "$@" || die "git add failed"
git -C "$dir" -c user.name=scratch -c user.email=scratch@example.invalid commit -q -m "scratch" || die "git commit failed"
