#!/bin/bash
# For each changed-file scenario, starts from empty DerivedData (no cache, like Xcode Cloud)
# and times build-for-testing + test-without-building.
#
#   Scripts/measure-local.sh <repo> <workspace> <scheme> "name=changed/file" ...
#   "name=FULL" runs everything without Xcope (the baseline)
#
# Output: name, build seconds, test seconds, test bundles run, number of targets built
set -uo pipefail

TOOL_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
REPO="$1"; WORKSPACE="$2"; SCHEME="$3"; shift 3
DEST="${DEST:-platform=iOS Simulator,name=iPhone 17 Pro}"
OUT="${OUT:-$(mktemp -d)}"; mkdir -p "$OUT"
BIN="$TOOL_ROOT/.build/release/xcope"
swift build -c release --package-path "$TOOL_ROOT" >/dev/null

cd "$REPO"
SCHEME_FILE="$(find . -path ./Tuist/.build -prune -o -name "$SCHEME.xcscheme" -print | grep xcshareddata | head -1)"
cp "$SCHEME_FILE" "$OUT/scheme.backup"

printf "%-22s %8s %8s  %s\n" "scenario" "build(s)" "test(s)" "tests run / targets built"
for scenario in "$@"; do
  name="${scenario%%=*}"; file="${scenario#*=}"
  cp "$OUT/scheme.backup" "$SCHEME_FILE"
  if [ "$file" != "FULL" ]; then
    echo "$file" | "$BIN" --base HEAD --scheme "$SCHEME" --changed-files - > "$OUT/$name-xcope.txt" 2>&1
  fi

  DD="$OUT/dd-$name"; rm -rf "$DD" "$OUT/$name.xcresult"
  s=$(date +%s)
  xcodebuild build-for-testing -workspace "$WORKSPACE" -scheme "$SCHEME" -destination "$DEST" \
    -derivedDataPath "$DD" > "$OUT/$name-build.log" 2>&1
  b=$?; m=$(date +%s)
  xcodebuild test-without-building -workspace "$WORKSPACE" -scheme "$SCHEME" -destination "$DEST" \
    -derivedDataPath "$DD" -resultBundlePath "$OUT/$name.xcresult" > "$OUT/$name-test.log" 2>&1
  t=$?; e=$(date +%s)

  ran="$(xcrun xcresulttool get test-results tests --path "$OUT/$name.xcresult" 2>/dev/null \
    | jq -r '[.. | objects | select(.nodeType=="Unit test bundle") | .name] | sort | join(",")')"
  built="$(grep -oE "\(in target '[^']+' from project" "$OUT/$name-build.log" | sort -u | wc -l | tr -d ' ')"
  status=""; [ $b -ne 0 ] && status=" (build failed)"; [ $t -ne 0 ] && status="$status (test failed $t)"
  printf "%-22s %8s %8s  %s / %s%s\n" "$name" "$((m - s))" "$((e - m))" "${ran:--}" "$built" "$status"
done
cp "$OUT/scheme.backup" "$SCHEME_FILE"
echo "Logs: $OUT"
