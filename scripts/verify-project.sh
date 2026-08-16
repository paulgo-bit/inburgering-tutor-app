#!/usr/bin/env bash
set -euo pipefail

PASS=0
FAIL=0
WARN=0

pass() { echo "PASS: $*"; PASS=$((PASS + 1)); }
fail() { echo "FAIL: $*"; FAIL=$((FAIL + 1)); }
warn() { echo "WARN: $*"; WARN=$((WARN + 1)); }
evidence() { echo "EVIDENCE: $*"; }

# Portable content search (avoid flaky IDE-bundled ripgrep directory behaviour)
contains_in() {
  local pattern="$1"
  shift
  grep -R -q -i -E -- "$pattern" "$@" 2>/dev/null
}

contains_fixed_in() {
  local pattern="$1"
  shift
  grep -R -q -i -F -- "$pattern" "$@" 2>/dev/null
}

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  fail "Not inside a Git repository"
  echo "SUMMARY: PASS=$PASS FAIL=$FAIL WARN=$WARN"
  exit 1
fi
pass "Inside a Git repository"
evidence "toplevel=$(git rev-parse --show-toplevel)"

REQUIRED_FILES=(
  README.md
  .gitignore
  docs/product-brief.md
  docs/target-user.md
  docs/scope-and-non-goals.md
  docs/architecture.md
  docs/content-rights-and-provenance.md
  docs/official-source-register.md
  docs/accessibility.md
  docs/security-and-privacy.md
  docs/risk-register.md
  docs/test-plan.md
  docs/milestone-log.md
  docs/decision-log.md
  docs/changelog.md
  docs/prompts-used.md
  private_content/README.md
  sample_content/README.md
  creator/series-bible.md
  creator/visual-style-guide.md
  creator/episode-index.md
  creator/monetisation-log.md
  creator/episodes/M00-project-charter/README.md
  creator/episodes/M00-project-charter/script.md
  creator/episodes/M00-project-charter/shot-list.md
  creator/episodes/M00-project-charter/hyperframes-plan.md
  creator/episodes/M00-project-charter/rights-check.md
  creator/episodes/M00-project-charter/experiment.md
  scripts/verify-private-content.sh
  scripts/verify-project.sh
  "Vibe Code Inburgering App.txt"
  "Competitive analysis strategy.txt"
)

for f in "${REQUIRED_FILES[@]}"; do
  if [[ ! -f "$f" ]]; then
    fail "Missing required file: $f"
  elif [[ ! -s "$f" ]]; then
    fail "Required file is empty: $f"
  else
    pass "Exists and non-empty: $f"
  fi
done

MASTER="Vibe Code Inburgering App.txt"
MASTER_CONCEPTS=(
  "macOS is the first and current supported platform"
  "Apple Silicon"
  "SwiftUI"
  "Application monetisation"
  "HyperFrames creator"
)

for c in "${MASTER_CONCEPTS[@]}"; do
  if grep -q -i -F -- "$c" "$MASTER"; then
    pass "Master contains concept: $c"
  else
    fail "Master missing concept: $c"
  fi
done

DOC_PATHS=(README.md docs creator private_content sample_content)

check_doc_concept() {
  local label="$1"
  local pattern="$2"
  if contains_in "$pattern" "${DOC_PATHS[@]}"; then
    pass "Docs contain: $label"
    evidence "pattern=$pattern"
  else
    fail "Docs missing: $label"
    evidence "pattern=$pattern"
  fi
}

check_doc_concept "macOS-first scope" "macOS"
check_doc_concept "Apple Silicon assumption pending inspection" "Apple Silicon"
check_doc_concept "SwiftUI provisional status" "provisional"
check_doc_concept "Tauri fallback" "Tauri"
check_doc_concept "application monetisation outside scope" "application monetisation"
check_doc_concept "creator monetisation boundary" "creator monetisation"
check_doc_concept "study-book private-reference boundary" "private reference"
check_doc_concept "public_demo_safe default false" "public_demo_safe"
check_doc_concept "PWA recommendation deferred" "PWA"
check_doc_concept "Milestone 0 human-reviewed completion" "human reviewed"

if contains_fixed_in "SwiftUI" "${DOC_PATHS[@]}"; then
  pass "Docs contain SwiftUI language"
else
  fail "Docs missing SwiftUI language"
fi

ACTIVE_SCAN_FILES=()
while IFS= read -r path; do
  ACTIVE_SCAN_FILES+=("$path")
done < <(find README.md docs creator private_content sample_content -type f 2>/dev/null | sort)

PROHIBITED=(
  PowerShell
  MSVC
  WebView2
  ".msi"
  ".exe"
  "Windows 10"
  "Windows 11"
)

for term in "${PROHIBITED[@]}"; do
  hits=""
  if [[ ${#ACTIVE_SCAN_FILES[@]} -gt 0 ]]; then
    hits=$(grep -n -F -- "$term" "${ACTIVE_SCAN_FILES[@]}" 2>/dev/null || true)
  fi
  if [[ -z "$hits" ]]; then
    pass "No prohibited remnant: $term"
  else
    historical=$(printf '%s\n' "$hits" | grep -E 'docs/decision-log\.md|docs/changelog\.md' || true)
    non_historical=$(printf '%s\n' "$hits" | grep -Ev 'docs/decision-log\.md|docs/changelog\.md' || true)
    if [[ -n "$non_historical" ]]; then
      fail "Prohibited remnant in active docs: $term"
      evidence "$non_historical"
    fi
    if [[ -n "$historical" ]]; then
      warn "Historical reference to '$term' in decision log or changelog"
      evidence "$historical"
    fi
  fi
done

echo "EVIDENCE: bash -n scripts"
if bash -n scripts/verify-private-content.sh; then
  pass "bash -n scripts/verify-private-content.sh"
else
  fail "bash -n scripts/verify-private-content.sh"
fi
if bash -n scripts/verify-project.sh; then
  pass "bash -n scripts/verify-project.sh"
else
  fail "bash -n scripts/verify-project.sh"
fi

echo "NOTE: This script does not run application, Xcode, UI, microphone, or .app tests."

echo "SUMMARY: PASS=$PASS FAIL=$FAIL WARN=$WARN"
if [[ "$FAIL" -ne 0 ]]; then
  exit 1
fi
exit 0
