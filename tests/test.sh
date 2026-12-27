#!/usr/bin/env bash
# The tests of src/greeting.sh: each line is a case, and any failure exits 1.
set -uo pipefail
here=$(cd "$(dirname "$0")/.." && pwd)
failed=0
check() { # check <expected> <args...>
  local expected=$1; shift
  local got
  got=$(bash "$here/src/greeting.sh" "$@" 2>/dev/null)
  if [ "$got" = "$expected" ]; then echo "ok: $*"; else echo "FAILED: $* gave '$got', not '$expected'"; failed=1; fi
}
check "Hello, Ada!" Hello Ada
check "Goodbye, Grace!" Goodbye Grace
if bash "$here/src/greeting.sh" only-one 2>/dev/null; then echo "FAILED: one argument was accepted"; failed=1; else echo "ok: one argument refused"; fi
exit "$failed"
