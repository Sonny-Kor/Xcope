<p align="center">
  <img src="docs/images/logo.svg" width="140" alt="Xcope logo">
</p>

<h1 align="center">Xcope</h1>

<p align="center">
  <strong>Run only the tests a pull request can break, on Xcode Cloud.</strong>
</p>

<p align="center">
  <a href="https://github.com/Sonny-Kor/Xcope/releases"><img src="docs/images/badges/version.svg" alt="version 0.1.0"></a>
  <img src="docs/images/badges/swift.svg" alt="Swift 6.0">
  <img src="docs/images/badges/platform.svg" alt="macOS 14+">
  <img src="docs/images/badges/xcode-cloud.svg" alt="Xcode Cloud ready">
  <a href="LICENSE"><img src="docs/images/badges/license.svg" alt="MIT License"></a>
  <a href="CONTRIBUTING.md"><img src="docs/images/badges/prs.svg" alt="PRs welcome"></a>
</p>

<p align="center">
  <a href="#installation">Installation</a> |
  <a href="#how-it-works">How it works</a> |
  <a href="#examples">Examples</a> |
  <a href="#configuration">Configuration</a> |
  <a href="#results">Results</a> |
  <a href="CONTRIBUTING.md">Contributing</a>
</p>

<table align="center">
  <tr>
    <th>A PR that changes one feature module</th>
    <th>Without Xcope</th>
    <th>With Xcope</th>
  </tr>
  <tr>
    <td>Targets built (<a href="Examples/MultiFeature">MultiFeature</a> example)</td>
    <td align="center">16</td>
    <td align="center"><b>10</b></td>
  </tr>
  <tr>
    <td>Test cases run</td>
    <td align="center">680</td>
    <td align="center"><b>98</b></td>
  </tr>
  <tr>
    <td>Xcode Cloud run on a real 7-module app</td>
    <td align="center">5m 26s</td>
    <td align="center"><b>3m 59s</b></td>
  </tr>
  <tr>
    <td>Changes to your Xcode Cloud workflow</td>
    <td align="center">-</td>
    <td align="center"><b>none, one script</b></td>
  </tr>
</table>

---

Xcode Cloud rebuilds your whole workspace and runs every test on every pull request, even when the PR only touches a README. Xcope runs in `ci_post_clone.sh`, reads the PR's `git diff`, walks your target dependency graph backwards, and edits the scheme (or test plan) so `xcodebuild` builds and tests only the affected targets. Your workflow settings stay untouched.

```text
PR changes Networking
  → affected: Networking, FeatureProfile, App
  → tests run: NetworkingTests, FeatureProfileTests, AppTests
  → skipped: CoreTests, DomainTests, DesignSystemTests, FeatureHomeTests, FeatureSettingsTests
```

## Features

- **One script, no workflow changes.** Drop `ci_post_clone.sh` into `ci_scripts/` and you are done.
- **Understands real project layouts.** Xcode projects, local Swift packages, test plans, and Tuist multi-project workspaces.
- **Explains every decision.** The log shows why each target was kept, as a chain like `Networking → FeatureProfile → App`.
- **Safe by default.** Anything it cannot reason about runs the full suite, and it never fails your build.
- **No dependencies.** A single Swift binary that only uses `git`, `plutil` and `swift`, all present on Xcode Cloud.

## How it works

![How Xcope fits into an Xcode Cloud build](docs/images/flow.png)

1. **Changed files.** Uses the `CI_PULL_REQUEST_TARGET_COMMIT` and `CI_PULL_REQUEST_SOURCE_COMMIT` variables Xcode Cloud provides and runs `git diff base...head`. Xcode Cloud clones shallowly, so Xcope fetches the base commit if needed.
2. **Dependency graph.** Reads every `project.pbxproj` (converted to JSON with `plutil`) and every local `Package.swift` (with `swift package dump-package`). Tuist multi-project setups have no explicit links between projects, so Xcope also connects a target to whichever target builds the `.framework` it links.
3. **Owners.** Maps each changed file to the targets that own it (build phases, synchronized folders, package source folders).
4. **Reverse walk.** Follows dependency edges backwards from those targets. Everything reached is affected; everything else is not.
5. **Edit the scheme.** Removes unaffected `TestableReference`s and sets `buildForTesting="NO"` on unaffected build entries. With "Find Implicit Dependencies" on (the default), Xcode still builds whatever the remaining tests link. Test plans get unaffected targets removed, not just disabled, because a disabled target is still built.

More detail in [docs/how-it-works.md](docs/how-it-works.md).

## Examples

### A linear chain

`App → Feature → Domain → Data → Core`, each with its own test target. The deeper the change, the more runs. [Examples/LinearChain](Examples/LinearChain)

![Linear chain example](docs/images/linear-chain.png)

| Changed file | Tests Xcope keeps |
| --- | --- |
| `Modules/Core/Sources/Storage.swift` | all 5 |
| `Modules/Domain/Sources/UserName.swift` | DomainTests, FeatureTests, AppTests |
| `Modules/Feature/Sources/Greeting.swift` | FeatureTests, AppTests |
| `Modules/Data/Tests/DataTests.swift` | DataTests |
| `README.md` | AppTests (the sentinel) |

### Multiple features

Three feature modules share `Domain`, `DesignSystem` and `Networking`, each in its own Tuist project. A change in one feature never runs another feature's tests. [Examples/MultiFeature](Examples/MultiFeature)

![Multi-feature example](docs/images/multi-feature.png)

| Changed file | Tests Xcope keeps |
| --- | --- |
| `Projects/FeatureProfile/Sources/FeatureProfile.swift` | FeatureProfileTests, AppTests |
| `Projects/Networking/Sources/Networking.swift` | NetworkingTests, FeatureProfileTests, AppTests |
| `Projects/DesignSystem/Sources/DesignSystem.swift` | DesignSystemTests, 3 feature tests, AppTests |
| `Projects/FeatureSettings/Tests/FeatureSettingsTests.swift` | FeatureSettingsTests |
| `Tuist/ProjectDescriptionHelpers/Module.swift` | everything (full run) |

[Examples/SampleApp](Examples/SampleApp) shows the same idea with local Swift packages and a test plan.

## Installation

### 1. Add the script to Xcode Cloud (recommended)

Copy [`Templates/ci_scripts/ci_post_clone.sh`](Templates/ci_scripts/ci_post_clone.sh) to `ci_scripts/ci_post_clone.sh` next to your `.xcodeproj` or `.xcworkspace`, make it executable, and set the two lines at the top:

```sh
XCOPE_ARGS="--scheme MyApp"     # the scheme your workflow's Test action uses
XCOPE_VERSION="0.1.0"
```

```bash
chmod +x ci_scripts/ci_post_clone.sh
git add ci_scripts && git commit -m "Run only affected tests on Xcode Cloud"
```

The script downloads the pinned release from GitHub, optionally checks its SHA-256 (`XCOPE_SHA256`), and runs Xcope only on pull request builds. If your workflow uses a test plan, pass `--test-plan MyApp.xctestplan` instead.

If you already have a `ci_post_clone.sh` (for example one that runs `tuist generate`), paste the Xcope part **after** project generation, since Xcope reads the generated project and scheme files.

### 2. Commit the binary

If your builds should not depend on GitHub being reachable, download `xcope-<version>-macos.zip` from [Releases](https://github.com/Sonny-Kor/Xcope/releases), commit the `xcope` binary as `ci_scripts/bin/xcope`, and set `XCOPE_BIN=ci_scripts/bin/xcope` in the script.

### 3. Run it locally

```bash
# Mint
mint run Sonny-Kor/Xcope@0.1.0 --scheme MyApp --base origin/main --dry-run

# From source
git clone https://github.com/Sonny-Kor/Xcope && cd Xcope
swift build -c release
.build/release/xcope --scheme MyApp --base origin/main --dry-run
```

`--dry-run` prints what would change without touching any file, which is the easiest way to check the result on your project before adding it to CI.

### Requirements

- Xcode 15 or later, macOS 14 or later (Xcode Cloud's default images qualify)
- Xcode projects, local Swift packages, Tuist-generated projects (single or multi-project)
- Not yet: CocoaPods, finer-grained handling of remote package version changes

## Configuration

Optional `.xcope.json` at the repository root:

```json
{
  "sentinel": "AppTests",
  "ignorePatterns": ["**/*.md", "docs/**"],
  "fullRunPatterns": ["Scripts/**"],
  "unownedFiles": "ignore",
  "extraOwners": { "Shared/Fonts/**": ["DesignSystem"] }
}
```

| Key | Meaning |
| --- | --- |
| `sentinel` | Test target to keep when nothing is affected. `xcodebuild` fails a test action with no tests, so pick a fast one. |
| `ignorePatterns` | Changes to matching files are ignored. |
| `fullRunPatterns` | Changes to matching files run everything. |
| `unownedFiles` | Files that belong to no target: `"ignore"` (default) or `"full"`. |
| `extraOwners` | Ownership Xcope cannot see, such as resources copied by a script. |

These files always trigger a full run: `Package.resolved`, `*.pbxproj`, `*.xcconfig`, `*.xcscheme`, `*.xcworkspacedata`, `*.xctestplan`, `ci_scripts/**`, `.xcope.json`, `Tuist/**`, `Workspace.swift`, `Tuist.swift`. A changed `Package.swift` or Tuist `Project.swift` affects every target it defines.

## Command line

```text
xcope (--test-plan <path> | --scheme <name|path>)... (--xcode-cloud | --base <ref>) [options]

  --xcode-cloud          Take base/head from Xcode Cloud. Outside a PR build, or on any error,
                         edits nothing and exits 0 (= full run).
  --base <ref>           Commit or branch to compare against
  --head <ref>           Defaults to HEAD
  --root <path>          Repository root (defaults to the git root)
  --changed-files <file> Read changed paths from a file instead of git diff ("-" for stdin)
  --dry-run              Print the result without editing anything
  --json                 Print the result as JSON
```

## Results

### The examples, measured

Every example module has 24 source files and 97 or 98 test cases, so the numbers below come from real compiling and testing. Each scenario starts from a fresh copy and empty DerivedData, like an Xcode Cloud run, and is the median of 3 runs on an M3 Pro Mac with an iOS simulator. You can reproduce them with `Scripts/benchmark-examples.sh`.

**[LinearChain](Examples/LinearChain)** (App → Feature → Domain → Data → Core)

| PR changes | Targets built | Test bundles | Test cases | Build + test |
| --- | --- | --- | --- | --- |
| Nothing skipped (no Xcope) | 10 | 5 | 389 | 18 s |
| Core | 10 | 5 | 389 | 18 s |
| Domain | 8 | 3 | 195 | 15 s |
| Feature | 7 | 2 | 98 | 15 s |
| A test file in Data | 6 | 1 | 97 | **12 s** |
| README | 6 | 1 (sentinel) | 1 | 13 s |

**[MultiFeature](Examples/MultiFeature)** (3 features over Domain, DesignSystem, Networking, Core)

| PR changes | Targets built | Test bundles | Test cases | Build + test |
| --- | --- | --- | --- | --- |
| Nothing skipped (no Xcope) | 16 | 8 | 680 | 24 s |
| Core | 16 | 8 | 680 | 24 s |
| DesignSystem | 13 | 5 | 389 | 19 s |
| Networking | 11 | 3 | 195 | 17 s |
| FeatureProfile | 10 | 2 | 98 | 17 s |
| A test file in FeatureSettings | 4 | 1 | 97 | **12 s** |
| App | 9 | 1 | 1 | 15 s |

The lower in the graph a change is, the more it fans out: changing `Core` runs everything, because everything depends on it, and that is the correct answer. Changes in a feature or a test file skip most of the work. Each `xcodebuild` call also has a fixed startup cost of several seconds, so on projects this small the time saved is smaller than the work skipped; on a real app, where each module takes far longer to compile, the gap grows.

### A real app on Xcode Cloud

Measured on Xcode Cloud with a real app: 7 framework modules plus an app and a widget, generated by Tuist, with Firebase among its dependencies. Each scenario was pushed twice, once with Xcope and once without.

| PR changes | Tests kept | With Xcope | Without | Saved |
| --- | --- | --- | --- | --- |
| One test file in Domain | DomainTests | 3:59 | 5:26 | 87 s |
| README only | sentinel | 4:01 | 5:30 | 89 s |
| Presentation module | PresentationTests | 5:02 | 5:36 | 34 s |
| App target only | sentinel | 4:58 | 5:36 | 38 s |

In the first scenario `build-for-testing` dropped from 47 s (74 targets) to 11 s (5 targets). Changes near the top of the graph (the app, or a module the app embeds with everything else) still rebuild most of the app, so the saving is smaller. About 2.5 minutes of every run is fixed cost Xcope cannot touch: starting the VM, installing Tuist, fetching dependencies.

## Contributing

Issues and pull requests are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md) for how to build, test and check your change against the examples.

## License

[MIT](LICENSE)
