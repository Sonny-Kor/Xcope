# Contributing to Xcope

Thanks for helping. Bug reports, project layouts Xcope gets wrong, docs fixes and code are all welcome.

## Reporting a problem

Most bugs are "Xcope kept the wrong tests" or "Xcope ran everything when it did not need to". The fastest way to fix those is a reproduction:

1. Run Xcope locally with `--dry-run --json` on the same change:
   ```bash
   xcope --scheme MyApp --base origin/main --dry-run --json
   ```
2. Open a [bug report](https://github.com/Sonny-Kor/Xcope/issues/new?template=bug_report.yml) with the output, the files that changed, and what you expected.
3. If you can, describe the project layout (Xcode project, local packages, Tuist, how targets depend on each other). A tiny example project is even better.

Please do not paste secrets. Xcode Cloud logs can contain team ids and URLs you may not want to share.

## Development setup

Requirements: macOS 14+, Xcode 16+ (Swift 6 toolchain). [Tuist](https://tuist.dev) only if you change the example projects.

```bash
git clone https://github.com/Sonny-Kor/Xcope && cd Xcope
swift build
swift test
Scripts/check-examples.sh          # runs Xcope on the examples and checks the kept tests
Scripts/simulate-xcode-cloud.sh    # full Xcode Cloud simulation with shallow clones (SampleApp)
```

`Scripts/simulate-xcode-cloud.sh --xcodebuild` also runs `build-for-testing` and `test-without-building` and checks which test bundles were actually built and run. It takes a few minutes.

## Project layout

| Path | What lives there |
| --- | --- |
| `Sources/XcopeKit/Analyzer.swift` | The pipeline: changed files → graph → owners → affected → edits |
| `Sources/XcopeKit/XcodeProjectLoader.swift` | Reads `project.pbxproj` through `plutil` |
| `Sources/XcopeKit/SwiftPackageLoader.swift` | Reads local packages through `swift package dump-package` |
| `Sources/XcopeKit/Graph.swift` | Dependency graph, file ownership, reverse walk |
| `Sources/XcopeKit/Scheme.swift`, `TestPlan.swift` | Editing `.xcscheme` and `.xctestplan` |
| `Sources/XcopeKit/XcodeCloud.swift` | Xcode Cloud variables and the text/JSON report |
| `Sources/xcope/main.swift` | Command line parsing |
| `Examples/` | Projects used by the checks and the README |
| `Templates/ci_scripts/` | The script users copy into their repository |

## Pull requests

1. Open an issue first for anything larger than a small fix, so we can agree on the approach.
2. Branch from `main`, keep the change focused, and add or update tests:
   - logic changes: a test in `Tests/XcopeKitTests`
   - new project layouts: an example under `Examples/` and cases in `Scripts/check-examples.sh`
3. Make sure `swift test` and `Scripts/check-examples.sh` pass. CI runs both.
4. Add a line under `[Unreleased]` in `CHANGELOG.md` if users will notice the change.
5. Fill in the pull request template.

### Ground rules for changes

- **Never break a user's build.** In `--xcode-cloud` mode every failure must end in exit code 0 with nothing edited, so the full suite runs.
- **When unsure, run more.** A false "affected" costs a little time; a false "not affected" hides a broken test. Prefer full runs over guesses.
- **No dependencies.** Xcope must work on a clean Xcode Cloud image with only `git`, `plutil` and `swift`.
- Keep output and docs in English.

## Code of conduct

Be kind and assume good intent. Harassment or personal attacks are not tolerated in issues, pull requests or discussions; maintainers may remove such content and block repeat offenders.
