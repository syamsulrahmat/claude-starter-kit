#!/usr/bin/env bash
# Usage: snapshot.sh <findings-file>   (path relative to the repo root)
# Prints one fingerprint of HEAD, tracked changes and untracked files, leaving
# out only the given findings file. /review compares the value before and after
# the reviewer runs. On any error nothing is printed and the exit code is not 0.
# Limit: files ignored by git (.env, node_modules, build output) are not covered.
set -euo pipefail

findings=${1:?usage: snapshot.sh <findings-file>}
cd "$(git rev-parse --show-toplevel)"
case $findings in /*) echo "snapshot: path must be relative to the repo root" >&2; exit 2 ;; esac
scope=(. ":(exclude,literal)$findings")

body=$(mktemp)
trap 'rm -f "$body"' EXIT

hash_path() {
  if [ -L "$1" ]; then
    printf 'link %s -> %s\n' "$1" "$(readlink "$1")"
  elif [ -d "$1" ]; then # nested git repo: git lists only the folder
    find "$1" -name .git -prune -o \( -type f -o -type l \) -print0 | LC_ALL=C sort -z |
      while IFS= read -r -d '' inner; do hash_path "$inner"; done
  else
    printf 'file %s ' "$1"
    git hash-object --no-filters -- "$1"
  fi
}

{
  git rev-parse --verify HEAD
  git status --porcelain -uall -- "${scope[@]}"
  git diff --binary HEAD -- "${scope[@]}"
  git ls-files --others --exclude-standard -z -- "${scope[@]}" |
    while IFS= read -r -d '' path; do hash_path "$path"; done
} >"$body"

git hash-object --no-filters -- "$body"
