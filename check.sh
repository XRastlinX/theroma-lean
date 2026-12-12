#!/usr/bin/env bash
# Re-run every proof. Main files must compile (rc 0); ExpectedFail files must be refused (rc 1).
# Needs Lean 4.36.0 (elan: `lean +v4.36.0`). Core library only, no Mathlib.
cd "$(dirname "$0")"; bad=0
for f in exhibits/*/*.lean; do
  lean +v4.36.0 -DwarningAsError=true "$f" > /dev/null 2>&1; rc=$?
  case "$(basename "$f")" in ExpectedFail_*) want=1;; *) want=0;; esac
  if [ $rc -eq $want ]; then echo "ok   $f (rc $rc)"; else echo "FAIL $f (rc $rc, wanted $want)"; bad=1; fi
done
exit $bad
