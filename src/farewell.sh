#!/usr/bin/env bash
# farewell.sh <name>: prints "Goodbye, <name>!".
set -euo pipefail
if [ "$#" -ne 1 ]; then
  echo "usage: farewell.sh <name>" >&2
  exit 2
fi
exec bash "$(dirname "$0")/greeting.sh" Goodbye "$1"
