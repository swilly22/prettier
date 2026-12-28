#!/usr/bin/env bash
# run one test file under c8, its LCOV to $2
set -uo pipefail
id=$1; out=$2
tmp=$(mktemp -d)
node_modules/.bin/c8 --reporter=lcovonly --report-dir="$tmp/report" --temp-directory="$tmp/v8" \
  node_modules/.bin/jest --ci --runTestsByPath "$id"
rc=$?
mv "$tmp/report/lcov.info" "$out" 2>/dev/null
rm -rf "$tmp"
exit $rc
