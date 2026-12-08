# Changelog

## 0.4.0

### macOS release packaging

- First packaged macOS release: an unsigned DMG for Apple Silicon,
  macOS 14 (Sonoma) or later.
- Bundle identifier changed to `net.goodboyprojects.counterpunch`;
  organization name and domain set to Good Boy Projects.
- `build-app.sh` now requires a clean, exactly-tagged commit for a
  release build (with a `--dev` flag for local test builds), verifies
  the app's ad-hoc code signature, and regenerates version metadata
  before building so the app always reports the version it was built
  from.
- `make-dmg.sh` builds the release DMG and a matching `.sha256`
  checksum file (also with a `--dev` flag for test builds).
- Real third-party license texts are now generated and bundled in the
  app, along with the project's own license files.
- The About dialog now bundles `COPYRIGHT`/`THANKS`, generates an
  `AUTHORS` file at build time (bot accounts filtered out, duplicate
  author identities merged via `.mailmap`), and reads them correctly
  in the packaged app, where there is no `.git` to read from.
- Dropped the pyobjc/NSBundle app-name override in favor of
  `Info.plist`.
- README install instructions rewritten for Counterpunch, including
  the Gatekeeper approval steps for unsigned builds.

### Fixes

- Fixed a crash in the shapes tool: moving the mouse over the canvas
  before pressing a button (plain hover) threw `AttributeError`
  instead of being ignored.
- Added a drag threshold to the selection tool so that small mouse
  movements during a click no longer nudge selected points.
- Fixed OTF export failing in the packaged app (while TTF export kept
  working): the `cffsubr` binary it shells out to subroutinize CFF
  tables wasn't being bundled, and is now included in the build.
- Fixed several settings (export file formats, export compression
  formats, and a few window/splitter settings) being read back
  incorrectly due to a PySide6 `QSettings` behavior where reading a
  list-valued setting with an explicit scalar type returns an empty or
  zero value instead of the stored list.
