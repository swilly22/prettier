#!/usr/bin/env bash
# every test file Jest would run, repository-relative
set -euo pipefail
root=$(pwd -P)
node_modules/.bin/jest --listTests | sed "s|^$root/||; s|^$(pwd)/||" | sort
