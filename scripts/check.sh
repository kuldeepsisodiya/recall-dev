#!/bin/bash
# Builds and tests Recall, printing only errors, warnings and results.
# Usage: check.sh build | test [filter] | app | all
set -euo pipefail
root="${RECALL_ROOT:-$(cd -P "$(dirname "$0")/../.." && pwd)}"
derived="${RECALL_DERIVED_DATA:-$root/build}"
[ -f "$root/RecallKit/Package.swift" ] || { echo "RecallKit not found in $root. Set RECALL_ROOT." >&2; exit 2; }
log="$(mktemp -t recall-check)"

run() { # run <label> <command...>
  local label="$1"; shift
  if "$@" >"$log" 2>&1; then
    # Swift exits 0 when a filter matches nothing.
    if grep -q 'No matching test cases' "$log"; then echo "FAIL $label: nothing matched"; exit 1; fi
    grep -E 'warning:' "$log" | sort -u | head -10 || true
    grep -E 'Test run with|Executed [0-9]+ test' "$log" || true
    echo "PASS $label"
  else
    grep -E 'error:|✘|failed|Fatal' "$log" | sort -u | head -30 || tail -20 "$log"
    echo "FAIL $label (full log: $log)"; exit 1
  fi
}
package() {
  [ -d "$root/RecallKit/Vendor/onnxruntime.xcframework" ] ||
    { echo "ONNX Runtime is missing. Run $root/scripts/fetch-onnxruntime.sh (downloads about 26 MB)." >&2; exit 2; }
}
tests() {
  package
  if [ -n "${1:-}" ]; then
    run "tests matching $1" swift test --package-path "$root/RecallKit" --filter "$1"
  else run "all package tests" swift test --package-path "$root/RecallKit"; fi
}
app() {
  [ -d "$root/Recall.xcodeproj" ] || { echo "No Recall.xcodeproj in $root"; exit 2; }
  run "app build" xcodebuild -project "$root/Recall.xcodeproj" -scheme Recall -configuration Debug \
    -derivedDataPath "$derived" build
  echo "Launch it with: open \"$derived/Build/Products/Debug/Recall.app\""
}

case "${1:-}" in
  build) package; run "package build" swift build --package-path "$root/RecallKit" ;;
  test) tests "${2:-}" ;;
  app) app ;;
  all) tests; app ;;
  *) echo "Usage: check.sh build | test [filter] | app | all" >&2; exit 2 ;;
esac
rm -f "$log"
