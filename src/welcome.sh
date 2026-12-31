#!/usr/bin/env bash
# welcome.sh <name>: prints "Welcome, <name>!".
set -euo pipefail
if [ "$#" -ne 1 ]; then
  echo "usage: welcome.sh <name>" >&2
  exit 2
fi
exec bash "$(dirname "$0")/greeting.sh" Welcome "$1"
