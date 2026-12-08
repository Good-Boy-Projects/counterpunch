#!/usr/bin/env bash
# make-dmg.sh — build a DMG from the current build-app.sh output.
#
# Usage:
#   ./packaging/make-dmg.sh          # release DMG: requires a clean working
#                                     # tree with HEAD exactly on a vX.Y.Z tag
#   ./packaging/make-dmg.sh --dev    # dev DMG: passes --dev through to
#                                     # build-app.sh, named with the "-dev"
#                                     # version label it produces
#
# Wraps Counterpunch.app in a DMG containing the app and an /Applications
# symlink, and writes a matching .sha256 checksum file.
#
# This does not sign, notarize or staple anything, and touches no Apple
# account. The app is ad-hoc signed only (see build-app.sh); Gatekeeper is
# expected to show a first-launch warning for anyone who downloads this —
# that is documented, not a bug, in README.md.
set -euo pipefail

cd "$(dirname "$0")/.."

DEV_FLAG=()
if [ "${1:-}" = "--dev" ]; then
  DEV_FLAG=(--dev)
fi

./packaging/build-app.sh "${DEV_FLAG[@]}"

# Read back the version build-app.sh actually embedded, rather than
# recomputing it here — that way this script can never disagree with the
# app it just built, in release mode or --dev.
VERSION="$(/usr/libexec/PlistBuddy -c "Print :CFBundleShortVersionString" dist/Counterpunch.app/Contents/Info.plist)"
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
