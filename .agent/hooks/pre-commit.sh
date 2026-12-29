#!/usr/bin/env bash
set -euo pipefail

LINES=$(wc -l < AGENTS.md)
if [ "$LINES" -ge 100 ]; then
  echo "FAIL: AGENTS.md has $LINES lines (limit: <100)" >&2
  exit 1
fi

for forbidden in package.json package-lock.json vite.config.js tsconfig.json tailwind.config.js; do
  if [ -e "$forbidden" ]; then
    echo "FAIL: Forbidden build artifact detected: $forbidden" >&2
    exit 1
  fi
done

echo "PASS: AGENTS.md ($LINES lines) & zero-build check green."
