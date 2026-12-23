#!/usr/bin/env bash
# Checks that hold for every project. Runs on Linux and on macOS (bash 3.2, BSD tools).
set -eu

fail=0

# 1. Paths that differ only by letter case collide on the Mac's case-insensitive disk.
dupes="$(git ls-files | tr '[:upper:]' '[:lower:]' | sort | uniq -d)"
if [ -n "$dupes" ]; then
  echo "Paths that differ only by case:"
  echo "$dupes"
  fail=1
fi

# 2. Shell scripts pass shellcheck, when it is installed.
scripts="$(git ls-files '*.sh')"
if [ -n "$scripts" ] && command -v shellcheck >/dev/null 2>&1; then
  # shellcheck disable=SC2086
  shellcheck $scripts || fail=1
fi

# 3. No hardcoded Linux home directory in tracked files.
if git grep -n -I -e '/home/dev/' -- . ':!scripts/portability-check.sh' ':!AGENTS.md'; then
  echo "Hardcoded /home/dev/ path (see above). Use the home directory from the environment."
  fail=1
fi

if [ "$fail" -eq 0 ]; then
  echo "portability: ok"
fi
exit "$fail"
