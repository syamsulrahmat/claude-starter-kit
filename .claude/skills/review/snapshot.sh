#!/usr/bin/env bash
# Prints one fingerprint of the repo: HEAD, tracked changes and untracked files.
# /review runs it before and after the reviewer; a different value means the
# reviewer touched something other than the findings file.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"

scope=(. ':(exclude)context/reviews' ':(exclude)kit/reviews')

{
  git rev-parse HEAD
  git status --porcelain -uall -- "${scope[@]}"
  git diff --binary HEAD -- "${scope[@]}"
  git ls-files --others --exclude-standard -z -- "${scope[@]}" |
    while IFS= read -r -d '' file; do
      printf '%s ' "$file"
      git hash-object -- "$file"
    done
} | git hash-object --stdin
