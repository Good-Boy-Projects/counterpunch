<div align="center">

<img src="packaging/counterpunch-logo-1024.png" alt="Counterpunch icon" width="128">

# Counterpunch

**A UFO-native font editor for macOS and Linux**

</div>

Counterpunch is a modern font editor built with Python 3 and PySide6 (Qt 6). It is a
fork of [TruFont](https://trufont.github.io), ported from PyQt5 to PySide6 and
developed independently. It works directly on UFO sources. It is built for
macOS, with Linux support planned.

**Status:** early development (0.x). Expect rough edges - we're working on it!!!

## Install

Download the latest DMG from the
[releases page](https://github.com/Good-Boy-Projects/counterpunch/releases) and
drag `Counterpunch.app` to `/Applications`.

The app is not signed with an Apple Developer ID, so macOS will block the
first launch. Approve it under System Settings → Privacy & Security → Open
Anyway. A SHA-256 checksum is published with each release.

Requires Apple Silicon and macOS 14 (Sonoma) or later. Tested on macOS 15.7.3;
macOS 14 has not been tested yet.

## Running from source

For development, or on an Intel Mac:

```
git clone https://github.com/Good-Boy-Projects/counterpunch.git
cd counterpunch
uv venv --python 3.12
source .venv/bin/activate
uv pip install -e ".[dev]"
python -m counterpunch
```

This needs [uv](https://docs.astral.sh/uv/) (`brew install uv`) and Python 3.12.

## Contributing

Bug reports, ideas and pull requests are welcome. Open an
[issue](https://github.com/Good-Boy-Projects/counterpunch/issues) to report a
problem or to discuss a change before starting on something large. For code
changes, work on a branch, keep commits focused, and make sure `pytest` passes.

## Versioning

Releases use semantic version tags with a `v` prefix, such as `v0.4.0`.

## License

Counterpunch is licensed under the GNU GPL v3 or the GNU LGPL v3, at your
option, as inherited from TruFont. See `COPYRIGHT`, `LICENSE.GPLv3` and
`LICENSE.LGPLv3`. Credits are in `THANKS`, and the licenses of bundled
third-party software are in `THIRD_PARTY_LICENSES.txt`.