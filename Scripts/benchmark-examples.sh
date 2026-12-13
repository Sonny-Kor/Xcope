#!/bin/bash
# Measures every example scenario twice: the full suite, and with Xcope applied.
# Each run starts from a fresh copy of the example and empty DerivedData, like Xcode Cloud.
#
#   Scripts/benchmark-examples.sh [LinearChain|MultiFeature ...]
#   RUNS=3 DEST="id=<simulator udid>" Scripts/benchmark-examples.sh
#
# Prints a Markdown table per example and writes raw numbers to $OUT/results.csv.
set -uo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="${OUT:-$(mktemp -d)}"; mkdir -p "$OUT"
RUNS="${RUNS:-1}"
if [ -z "${DEST:-}" ]; then
  UDID="$(xcrun simctl list devices available -j | jq -r '[.devices[][] | select(.name | startswith("iPhone"))] | (map(select(.state == "Booted")) + .)[0].udid')"
  DEST="id=$UDID"
fi
swift build -c release --package-path "$ROOT" >/dev/null
BIN="$ROOT/.build/release/xcope"

# example | workspace | scheme | xcope flag | label | changed file (FULL = no Xcope)
CASES=(
  "LinearChain|LinearChain.xcworkspace|LinearChain|--test-plan LinearChain.xctestplan|Full suite (no Xcope)|FULL"
  "LinearChain|LinearChain.xcworkspace|LinearChain|--test-plan LinearChain.xctestplan|Change Core|Modules/Core/Sources/Storage.swift"
  "LinearChain|LinearChain.xcworkspace|LinearChain|--test-plan LinearChain.xctestplan|Change Domain|Modules/Domain/Sources/UserName.swift"
  "LinearChain|LinearChain.xcworkspace|LinearChain|--test-plan LinearChain.xctestplan|Change Feature|Modules/Feature/Sources/Greeting.swift"
  "LinearChain|LinearChain.xcworkspace|LinearChain|--test-plan LinearChain.xctestplan|Change a Data test|Modules/Data/Tests/DataTests.swift"
  "LinearChain|LinearChain.xcworkspace|LinearChain|--test-plan LinearChain.xctestplan|Change README|README.md"
  "MultiFeature|MultiFeature.xcworkspace|MultiFeature-Workspace|--scheme MultiFeature-Workspace|Full suite (no Xcope)|FULL"
  "MultiFeature|MultiFeature.xcworkspace|MultiFeature-Workspace|--scheme MultiFeature-Workspace|Change Core|Projects/Core/Sources/Core.swift"
  "MultiFeature|MultiFeature.xcworkspace|MultiFeature-Workspace|--scheme MultiFeature-Workspace|Change DesignSystem|Projects/DesignSystem/Sources/DesignSystem.swift"
  "MultiFeature|MultiFeature.xcworkspace|MultiFeature-Workspace|--scheme MultiFeature-Workspace|Change Networking|Projects/Networking/Sources/Networking.swift"
  "MultiFeature|MultiFeature.xcworkspace|MultiFeature-Workspace|--scheme MultiFeature-Workspace|Change FeatureProfile|Projects/FeatureProfile/Sources/FeatureProfile.swift"
  "MultiFeature|MultiFeature.xcworkspace|MultiFeature-Workspace|--scheme MultiFeature-Workspace|Change a FeatureSettings test|Projects/FeatureSettings/Tests/FeatureSettingsTests.swift"
  "MultiFeature|MultiFeature.xcworkspace|MultiFeature-Workspace|--scheme MultiFeature-Workspace|Change App|Projects/App/Sources/App.swift"
)

median() { sort -n | awk '{a[NR]=$1} END {print a[int((NR+1)/2)]}'; }

echo "example,label,build_s,test_s,total_s,targets_built,test_bundles,test_cases,failed" > "$OUT/results.csv"
current=""
for case in "${CASES[@]}"; do
  IFS='|' read -r example workspace scheme flag label file <<<"$case"
  if [ $# -gt 0 ] && [[ " $* " != *" $example "* ]]; then continue; fi
  if [ "$example" != "$current" ]; then
    current="$example"
    echo; echo "### $example"; echo
    echo "| Scenario | Build | Test | Total | Targets built | Test bundles | Test cases |"
    echo "| --- | --- | --- | --- | --- | --- | --- |"
  fi

  builds=(); tests=()
  for run in $(seq "$RUNS"); do
    WORK="$OUT/work"; rm -rf "$WORK" "$OUT/dd" "$OUT/r.xcresult"
    rsync -a "$ROOT/Examples/$example/" "$WORK/"
    if [ "$file" != FULL ]; then
      # shellcheck disable=SC2086
      echo "$file" | "$BIN" --root "$WORK" --base HEAD $flag --changed-files - > "$OUT/xcope.log" 2>&1
    fi
    s=$(date +%s)
    xcodebuild build-for-testing -workspace "$WORK/$workspace" -scheme "$scheme" -destination "$DEST" \
      -derivedDataPath "$OUT/dd" > "$OUT/build.log" 2>&1 || echo "build failed: $label" >&2
    m=$(date +%s)
    xcodebuild test-without-building -workspace "$WORK/$workspace" -scheme "$scheme" -destination "$DEST" \
      -derivedDataPath "$OUT/dd" -resultBundlePath "$OUT/r.xcresult" > "$OUT/test.log" 2>&1 || echo "tests failed: $label" >&2
    e=$(date +%s)
    builds+=($((m - s))); tests+=($((e - m)))
  done
  b=$(printf '%s\n' "${builds[@]}" | median); t=$(printf '%s\n' "${tests[@]}" | median)
  targets="$(grep -m1 -oE 'Target dependency graph \([0-9]+ targets\)' "$OUT/build.log" | grep -oE '[0-9]+')"
  summary="$(xcrun xcresulttool get test-results summary --path "$OUT/r.xcresult" 2>/dev/null)"
  cases_run="$(jq -r .totalTestCount <<<"$summary")"; failed="$(jq -r .failedTests <<<"$summary")"
  bundles="$(xcrun xcresulttool get test-results tests --path "$OUT/r.xcresult" 2>/dev/null \
    | jq -r '[.. | objects | select(.nodeType=="Unit test bundle")] | length')"
  echo "$example,$label,$b,$t,$((b + t)),$targets,$bundles,$cases_run,$failed" >> "$OUT/results.csv"
  echo "| $label | ${b}s | ${t}s | **$((b + t))s** | $targets | $bundles | $cases_run |"
done
echo; echo "Raw results: $OUT/results.csv"
