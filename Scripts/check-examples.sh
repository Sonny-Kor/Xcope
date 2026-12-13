#!/bin/bash
# Runs Xcope against the example projects with a fixed list of changed files
# and checks which test targets it keeps. Used by CI and handy before sending a PR.
#
#   Scripts/check-examples.sh
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
swift build -c release --package-path "$ROOT" >/dev/null
BIN="$ROOT/.build/release/xcope"
FAILED=0

# example | --test-plan or --scheme value | changed file | expected kept tests (sorted, comma separated)
CASES=(
  "LinearChain|plan:LinearChain.xctestplan|Modules/Core/Sources/Storage.swift|AppTests,CoreTests,DataTests,DomainTests,FeatureTests"
  "LinearChain|plan:LinearChain.xctestplan|Modules/Domain/Sources/UserName.swift|AppTests,DomainTests,FeatureTests"
  "LinearChain|plan:LinearChain.xctestplan|Modules/Feature/Sources/Greeting.swift|AppTests,FeatureTests"
  "LinearChain|plan:LinearChain.xctestplan|Modules/Data/Tests/DataTests.swift|DataTests"
  "LinearChain|plan:LinearChain.xctestplan|README.md|AppTests"
  "LinearChain|plan:LinearChain.xctestplan|LinearChain.xcodeproj/project.pbxproj|FULL"
  "MultiFeature|scheme:MultiFeature-Workspace|Projects/Core/Sources/Core.swift|AppTests,CoreTests,DesignSystemTests,DomainTests,FeatureHomeTests,FeatureProfileTests,FeatureSettingsTests,NetworkingTests"
  "MultiFeature|scheme:MultiFeature-Workspace|Projects/DesignSystem/Sources/DesignSystem.swift|AppTests,DesignSystemTests,FeatureHomeTests,FeatureProfileTests,FeatureSettingsTests"
  "MultiFeature|scheme:MultiFeature-Workspace|Projects/Networking/Sources/Networking.swift|AppTests,FeatureProfileTests,NetworkingTests"
  "MultiFeature|scheme:MultiFeature-Workspace|Projects/FeatureProfile/Sources/FeatureProfile.swift|AppTests,FeatureProfileTests"
  "MultiFeature|scheme:MultiFeature-Workspace|Projects/FeatureSettings/Tests/FeatureSettingsTests.swift|FeatureSettingsTests"
  "MultiFeature|scheme:MultiFeature-Workspace|Projects/App/Sources/App.swift|AppTests"
  "MultiFeature|scheme:MultiFeature-Workspace|Tuist/ProjectDescriptionHelpers/Module.swift|FULL"
)

for case in "${CASES[@]}"; do
  IFS='|' read -r example target file expected <<<"$case"
  kind="${target%%:*}"; value="${target#*:}"
  if [ "$kind" = plan ]; then flag="--test-plan"; query='[.testPlans[].kept[]]'; else flag="--scheme"; query='[.schemes[].keptTests[]]'; fi

  json="$(echo "$file" | "$BIN" --root "$ROOT/Examples/$example" --base HEAD "$flag" "$value" --changed-files - --dry-run --json)"
  if [ "$(jq -r .fullRun <<<"$json")" = true ]; then
    actual=FULL
  else
    actual="$(jq -r "$query | sort | join(\",\")" <<<"$json")"
  fi

  if [ "$actual" = "$expected" ]; then
    echo "PASS $example: $file → $actual"
  else
    echo "FAIL $example: $file → $actual (expected $expected)"; FAILED=1
  fi
done
exit $FAILED
