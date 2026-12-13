#!/bin/sh
# Xcode Cloud runs this right after cloning, before it builds.
# Xcope keeps only the tests affected by the pull request's changes.
# If anything here fails, the build continues and the full test suite runs.
set -u

# ── Edit for your project ──────────────────────────────────────────────
# Pass the scheme your workflow's Test action uses, or the test plan it uses.
XCOPE_ARGS="--scheme MyApp"            # or: --test-plan MyApp.xctestplan
XCOPE_VERSION="0.1.0"
XCOPE_SHA256=""                        # optional: checksum from the release page
# ───────────────────────────────────────────────────────────────────────

cd "${CI_PRIMARY_REPOSITORY_PATH:-$(git rev-parse --show-toplevel)}" || exit 0

# If you generate your project (Tuist, XcodeGen), do it above this line:
# Xcope reads the generated .xcodeproj and scheme files.

if [ -z "${CI_PULL_REQUEST_TARGET_COMMIT:-}" ]; then
  echo "[xcope] Not a pull request build. Running the full test suite."
  exit 0
fi

# Set XCOPE_BIN to use a binary you already have (committed, or for local testing).
BIN="${XCOPE_BIN:-}"
if [ -z "$BIN" ]; then
  TMP="$(mktemp -d)"
  URL="https://github.com/Sonny-Kor/Xcope/releases/download/${XCOPE_VERSION}/xcope-${XCOPE_VERSION}-macos.zip"
  if ! curl -fsSL --retry 3 "$URL" -o "$TMP/xcope.zip"; then
    echo "[xcope] Could not download $URL. Running the full test suite."
    exit 0
  fi
  if [ -n "$XCOPE_SHA256" ] && ! echo "$XCOPE_SHA256  $TMP/xcope.zip" | shasum -a 256 -c - >/dev/null; then
    echo "[xcope] Checksum mismatch. Running the full test suite."
    exit 0
  fi
  unzip -q "$TMP/xcope.zip" -d "$TMP" && BIN="$TMP/xcope"
fi

# shellcheck disable=SC2086
"$BIN" --xcode-cloud $XCOPE_ARGS || echo "[xcope] Analysis failed. Running the full test suite."
exit 0
