#!/usr/bin/env bash
# make-dmg.sh — build a release DMG for the current tagged commit.
#
# Usage: ./packaging/make-dmg.sh
#
# Requires a clean working tree with HEAD exactly on a vX.Y.Z tag (the same
# requirement build-app.sh enforces, since this script calls it). Builds
# Counterpunch.app, then wraps it in a DMG containing the app and an
# /Applications symlink, and writes a matching .sha256 checksum file.
#
# This does not sign, notarize or staple anything, and touches no Apple
# account. The app is ad-hoc signed only (see build-app.sh); Gatekeeper is
# expected to show a first-launch warning for anyone who downloads this —
# that is documented, not a bug, in README.md.
set -euo pipefail

cd "$(dirname "$0")/.."

./packaging/build-app.sh

VERSION="$(git describe --tags --exact-match)"
DMG_NAME="Counterpunch-${VERSION}-arm64.dmg"
DMG_PATH="dist/${DMG_NAME}"

STAGING="$(mktemp -d)"
trap 'rm -rf "$STAGING"' EXIT

cp -R "dist/Counterpunch.app" "$STAGING/"
ln -s /Applications "$STAGING/Applications"

rm -f "$DMG_PATH"
hdiutil create -volname "Counterpunch" -srcfolder "$STAGING" -ov -format UDZO "$DMG_PATH"

(cd dist && shasum -a 256 "$DMG_NAME" > "${DMG_NAME}.sha256")

echo ""
echo "Done."
ls -lh "$DMG_PATH" "${DMG_PATH}.sha256"
