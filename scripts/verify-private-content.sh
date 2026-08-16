#!/usr/bin/env bash
set -euo pipefail

PASS=0
FAIL=0

pass() {
  echo "PASS: $*"
  PASS=$((PASS + 1))
}

fail() {
  echo "FAIL: $*"
  FAIL=$((FAIL + 1))
}

evidence() {
  echo "EVIDENCE: $*"
}

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  fail "Not inside a Git repository"
  exit 1
fi
pass "Inside a Git repository"
evidence "toplevel=$(git rev-parse --show-toplevel)"

README="private_content/README.md"
if [[ ! -f "$README" ]]; then
  fail "Missing $README"
  exit 1
fi
if [[ ! -s "$README" ]]; then
  fail "$README is empty"
  exit 1
fi
pass "$README exists and is non-empty"

SENTINEL="private_content/.m00-sentinel-$$-$RANDOM"
cleanup() {
  rm -f "$SENTINEL"
}
trap cleanup EXIT

: >"$SENTINEL"
evidence "created sentinel $SENTINEL"

if ! git check-ignore -v "$SENTINEL" >/dev/null 2>&1; then
  fail "Sentinel is not ignored by Git"
  evidence "$(git check-ignore -v "$SENTINEL" 2>&1 || true)"
else
  pass "Sentinel is ignored"
  evidence "$(git check-ignore -v "$SENTINEL")"
fi

if git ls-files --error-unmatch "$SENTINEL" >/dev/null 2>&1; then
  fail "Sentinel is tracked"
else
  pass "Sentinel is not tracked"
fi

echo "EVIDENCE: tracked files under private_content/"
TRACKED="$(git ls-files -- 'private_content/*' || true)"
if [[ -z "$TRACKED" ]]; then
  evidence "(none tracked yet — README may be untracked before first commit)"
  # Before first commit, ls-files is empty; ensure no tracked non-README by checking index
  pass "No tracked private_content files other than allowed README rule (none tracked)"
else
  while IFS= read -r path; do
    [[ -z "$path" ]] && continue
    evidence "$path"
    if [[ "$path" != "private_content/README.md" ]]; then
      fail "Tracked private_content file is not README.md: $path"
    fi
  done <<<"$TRACKED"
  if grep -qv '^private_content/README.md$' <<<"$TRACKED"; then
    :
  else
    pass "Only private_content/README.md is tracked under private_content/"
  fi
fi

# Also verify ignore rule applies to a generic private file pattern
if git check-ignore -v "$SENTINEL" >/dev/null 2>&1; then
  :
fi

echo "SUMMARY: PASS=$PASS FAIL=$FAIL"
if [[ "$FAIL" -ne 0 ]]; then
  exit 1
fi
exit 0
