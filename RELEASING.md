# Releasing

Releases are cut from `main` by pushing a version tag. The `Release` workflow tests, builds a universal (arm64 + x86_64) binary, and publishes it with its SHA-256 on GitHub Releases.

1. Make sure `main` is green.
2. Pick the version ([Semantic Versioning](https://semver.org/)). Before 1.0, bump the minor version for anything that changes which tests are kept or the command line, and the patch version for fixes.
3. Update:
   - `let version` in `Sources/xcope/main.swift`
   - `XCOPE_VERSION` in `Templates/ci_scripts/ci_post_clone.sh` and the `Examples/*/ci_scripts` copies
   - the version in `README.md` (installation and Mint examples) and in `docs/images/badges/version.svg`
   - `CHANGELOG.md`: rename `[Unreleased]` to the version and add a fresh `[Unreleased]`
4. Commit (`Release 0.2.0`), then tag and push:
   ```bash
   git tag 0.2.0 && git push origin main 0.2.0
   ```
5. Check the release page: the zip, the `.sha256` file, and the notes taken from the changelog.
6. Optional: update the Homebrew tap formula once one exists.

Tags have no `v` prefix so Mint (`mint run Sonny-Kor/Xcope@0.2.0`) and the download URL in the template use the same string.
