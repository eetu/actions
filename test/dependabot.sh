#!/usr/bin/env bash
# dependabot/check.sh against test/dependabot: good.yml passes, short.yml fails saying what
# short.out says, and a missing file fails.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
status=0
if bash dependabot/check.sh test/dependabot/good.yml; then
  echo "ok   good.yml"
else
  echo "FAIL good.yml"
  status=1
fi
out=$(bash dependabot/check.sh test/dependabot/short.yml)
code=$?
if [ "$code" -eq 1 ] && diff -u test/dependabot/short.out <(printf '%s\n' "$out"); then
  echo "ok   short.yml"
else
  echo "FAIL short.yml (exit $code)"
  status=1
fi
if bash dependabot/check.sh test/dependabot/missing.yml 2>/dev/null; then
  echo "FAIL a missing file passed"
  status=1
else
  echo "ok   a missing file fails"
fi
exit $status
