#!/usr/bin/env bash
# greeting.sh <word> <name>: prints "<word>, <name>!".
set -euo pipefail
if [ "$#" -ne 2 ]; then
  echo "usage: greeting.sh <word> <name>" >&2
  exit 2
fi
printf '%s, %s!\n' "$1" "$2"
