#!/bin/sh
# release-notes.sh against test/CHANGELOG.md: each expected/<tag>.md is what the tag prints,
# and a tag without a section fails.
set -eu
cd "$(dirname "$0")"
script=../release-notes/release-notes.sh
status=0
for want in expected/*.md; do
  tag=$(basename "$want" .md)
  if sh "$script" "$tag" CHANGELOG.md | diff -u "$want" -; then
    echo "ok   $tag"
  else
    echo "FAIL $tag"
    status=1
  fi
done
if sh "$script" v9.9.9 CHANGELOG.md >/dev/null 2>&1; then
  echo "FAIL v9.9.9 has no section and passed"
  status=1
else
  echo "ok   v9.9.9 fails"
fi
exit $status
