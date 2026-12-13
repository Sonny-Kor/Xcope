#!/bin/bash
# Turns Examples/SampleApp into a temporary git repository and, for each PR scenario, does what
# Xcode Cloud does: fresh clone → ci_post_clone.sh → build-for-testing → test-without-building.
#
#   Scripts/simulate-xcode-cloud.sh [--xcodebuild] [scenario name ...]
set -euo pipefail

TOOL_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WORK="${WORK:-$(mktemp -d)}"
DEST="${DEST:-platform=iOS Simulator,name=iPhone 17 Pro}"
RUN_XCODEBUILD=0
if [ "${1:-}" = "--xcodebuild" ]; then RUN_XCODEBUILD=1; shift; fi

swift build -c release --package-path "$TOOL_ROOT" >/dev/null
BIN="$TOOL_ROOT/.build/release/xcope"

ORIGIN="$WORK/origin"
rm -rf "$ORIGIN" && mkdir -p "$ORIGIN"
rsync -a --exclude .build --exclude .swiftpm "$TOOL_ROOT/Examples/SampleApp/" "$ORIGIN/"
git -C "$ORIGIN" init -q -b main
git -C "$ORIGIN" add -A
git -C "$ORIGIN" -c user.name=sim -c user.email=sim@example.com commit -qm "main"

# Scenario: name|file to change|expected test targets (sorted, comma separated). FULL = plan unchanged
SCENARIOS=(
  "network|Packages/Core/Sources/Network/APIClient.swift|AppTests,CoreTests,FeatureHomeTests,FeatureSettingTests,NetworkTests"
  "feature-setting|Packages/Features/Sources/FeatureSetting/SettingViewModel.swift|AppTests,FeatureSettingTests"
  "core-test-only|Packages/Core/Tests/CoreTests/CoreTests.swift|CoreTests"
  "app-only|App/Sources/SampleApp.swift|AppTests"
  "readme-only|README.md|AppTests"
  "features-manifest|Packages/Features/Package.swift|AppTests,FeatureHomeTests,FeatureSettingTests"
  "pbxproj|SampleApp.xcodeproj/project.pbxproj|FULL"
  "new-file|Packages/Core/Sources/Core/NewFile.swift|AppTests,CoreTests,FeatureHomeTests"
)

ALL="AppTests,CoreTests,FeatureHomeTests,FeatureSettingTests,NetworkTests"
FAILED=0

for scenario in "${SCENARIOS[@]}"; do
  IFS='|' read -r name file expected <<<"$scenario"
  if [ $# -gt 0 ] && [[ " $* " != *" $name "* ]]; then continue; fi

  git -C "$ORIGIN" checkout -q main
  git -C "$ORIGIN" checkout -q -B "pr/$name"
  mkdir -p "$ORIGIN/$(dirname "$file")"
  if [ "$name" = "new-file" ]; then
    echo 'public enum NewFile {}' > "$ORIGIN/$file"
  else
    printf '\n// change for %s\n' "$name" >> "$ORIGIN/$file"
  fi
  git -C "$ORIGIN" add -A
  git -C "$ORIGIN" -c user.name=sim -c user.email=sim@example.com commit -qm "$name"
  target_commit="$(git -C "$ORIGIN" rev-parse main)"
  source_commit="$(git -C "$ORIGIN" rev-parse HEAD)"

  # Shallow-clone only the PR branch, like Xcode Cloud. Xcope has to fetch the base commit itself.
  CLONE="$WORK/clone-$name"
  rm -rf "$CLONE"
  git clone -q --depth 1 --branch "pr/$name" "file://$ORIGIN" "$CLONE"

  echo "=== $name ($file)"
  (
    cd "$CLONE/ci_scripts"
    CI_PRIMARY_REPOSITORY_PATH="$CLONE" \
    CI_PULL_REQUEST_TARGET_COMMIT="$target_commit" \
    CI_PULL_REQUEST_TARGET_BRANCH="main" \
    CI_PULL_REQUEST_SOURCE_COMMIT="$source_commit" \
    XCOPE_BIN="$BIN" \
    ./ci_post_clone.sh
  ) | sed 's/^/    /'

  actual="$(jq -r '[.testTargets[].target.name] | sort | join(",")' "$CLONE/SampleApp.xctestplan")"
  [ "$expected" = "FULL" ] && expected="$ALL"
  if [ "$actual" = "$expected" ]; then
    echo "    PASS test plan: $actual"
  else
    echo "    FAIL test plan: $actual (expected: $expected)"; FAILED=1
  fi

  if [ "$RUN_XCODEBUILD" = 1 ]; then
    DD="$WORK/dd-$name"
    xcodebuild build-for-testing -workspace "$CLONE/SampleApp.xcworkspace" -scheme SampleApp \
      -destination "$DEST" -derivedDataPath "$DD" > "$WORK/$name-build.log" 2>&1
    built="$(grep -oE "\(in target '[^']+Tests(-product)?'" "$WORK/$name-build.log" | sed -E "s/.*'([^']+)'/\1/; s/-product//" | sort -u | paste -sd, -)"
    xcodebuild test-without-building -workspace "$CLONE/SampleApp.xcworkspace" -scheme SampleApp \
      -destination "$DEST" -derivedDataPath "$DD" -resultBundlePath "$WORK/$name.xcresult" > "$WORK/$name-test.log" 2>&1
    ran="$(xcrun xcresulttool get test-results tests --path "$WORK/$name.xcresult" \
      | jq -r '[.. | objects | select(.nodeType=="Unit test bundle") | .name] | sort | join(",")')"
    if [ "$built" = "$expected" ] && [ "$ran" = "$expected" ]; then
      echo "    PASS tests built: $built / tests run: $ran"
    else
      echo "    FAIL tests built: $built / tests run: $ran (expected: $expected)"; FAILED=1
    fi
  fi
done

echo "Work folder: $WORK"
exit $FAILED
