#!/usr/bin/env bash
# The tests of src/greeting.sh, src/farewell.sh and src/welcome.sh: each line is a case, and any failure exits 1.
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
got=$(bash "$here/src/farewell.sh" Ada 2>/dev/null)
if [ "$got" = "Goodbye, Ada!" ]; then echo "ok: farewell Ada"; else echo "FAILED: farewell Ada gave '$got', not 'Goodbye, Ada!'"; failed=1; fi
if bash "$here/src/farewell.sh" 2>/dev/null; then echo "FAILED: farewell with no name was accepted"; failed=1; else echo "ok: farewell with no name refused"; fi
got=$(bash "$here/src/welcome.sh" Ada 2>/dev/null)
if [ "$got" = "Welcome, Ada!" ]; then echo "ok: welcome Ada"; else echo "FAILED: welcome Ada gave '$got', not 'Welcome, Ada!'"; failed=1; fi
if bash "$here/src/welcome.sh" 2>/dev/null; then echo "FAILED: welcome with no name was accepted"; failed=1; else echo "ok: welcome with no name refused"; fi
exit "$failed"
