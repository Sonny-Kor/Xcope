# Changelog

All notable changes are listed here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and versions follow [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Fixed

- MultiFeature example: renamed the `Network` module to `Networking`. A framework named `Network` shadows Apple's `Network.framework` at test time, so every test runner crashed on launch.

### Added

- Example modules now carry realistic amounts of code and tests (`Scripts/fill-example-modules.py`), so the examples show real build and test time.
- `Scripts/benchmark-examples.sh` measures each example scenario with and without Xcope from a clean build. It replaces `Scripts/measure-local.sh`.

## [0.1.0]

### Added

- `xcope` command line tool that keeps only the tests affected by a pull request.
- Xcode Cloud mode (`--xcode-cloud`) using `CI_PULL_REQUEST_*` variables, with a safe fallback to the full suite.
- Scheme editing (`--scheme`): removes unaffected testables and turns off `buildForTesting` for unaffected build entries.
- Test plan editing (`--test-plan`): removes unaffected test targets.
- Dependency graph from `project.pbxproj`, local `Package.swift`, and Tuist multi-project setups (implicit framework links).
- `.xcope.json` with `sentinel`, `ignorePatterns`, `fullRunPatterns`, `unownedFiles` and `extraOwners`.
- Examples: LinearChain, MultiFeature, SampleApp.
