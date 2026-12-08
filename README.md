<div align="center">

<img src="packaging/counterpunch-logo-1024.png" alt="Counterpunch icon" width="128">

# Counterpunch

**A UFO-native font editor for macOS and Linux**

</div>

Counterpunch is a modern font editor built with Python 3 and PySide6 (Qt 6). It is a
fork of [TruFont](https://trufont.github.io), ported from PyQt5 to PySide6 and
developed independently. It works directly on UFO sources. It is built for
macOS, with Linux support planned.

**Status:** early development (0.x). Expect rough edges - I'm working on it!.

**System requirements:** the downloadable release build is Apple Silicon
only, macOS 14 (Sonoma) or later. Running from source works on Intel Macs
too, dependency support permitting.

## Getting started

Counterpunch is currently run from source. Only macOS is supported at the
moment; Linux is planned.

1.  Install [uv](https://docs.astral.sh/uv/) (`brew install uv`) and
    Python 3.12.

2.  Clone the repository and create a virtual environment:

    ```
    git clone git@github.com:Good-Boy-Projects/counterpunch.git
    cd counterpunch
    uv venv --python 3.12
    source .venv/bin/activate
    ```

3.  Install in editable mode:

    ```
    uv pip install -e ".[dev]"
    ```

4.  Run the app:

    ```
    python -m counterpunch
    ```

## Building the macOS app

Install PyInstaller in the virtual environment, then run the packaging script:

```
uv pip install pyinstaller
./packaging/build-app.sh
```

The app is written to `dist/Counterpunch.app`. Copy it to `/Applications` to
launch it from the Dock. Builds are unsigned, so macOS may ask you to approve
the first launch — see "Installing an unsigned app" below.

## Installing an unsigned app

Counterpunch is open source and free to use, and the project does not pay
for Apple's Developer ID program. Because of that, the app is not signed
with an Apple Developer ID and is not notarized, which is why macOS blocks
the first launch — this is expected, and does not mean anything is wrong
with the download.

Tested on macOS 15.7.3 (Apple Silicon). macOS 14 (Sonoma) is the minimum
supported version but has not been tested yet; Intel Macs are not
supported by the release build (see "System requirements" above).

Download the DMG from the [releases page](https://github.com/Good-Boy-Projects/counterpunch/releases),
then:

1.  Drag `Counterpunch.app` to `/Applications`.
2.  Try to open it. macOS will refuse the first launch and show a warning.
3.  Go to System Settings → Privacy & Security, and under "Security" click
    "Open Anyway" next to the mention of Counterpunch. Confirm in the
    dialog that follows.

Alternatively, from Terminal, after copying the app to `/Applications`:

```
xattr -dr com.apple.quarantine /Applications/Counterpunch.app
```

To verify your download, check its SHA-256 checksum against the `.sha256`
file published with the release:

```
shasum -a 256 -c Counterpunch-<version>-arm64.dmg.sha256
```

You can also build Counterpunch yourself from source instead of using a
downloaded binary — see "Getting started" above.

## Versioning

Releases use semantic version tags with a `v` prefix, such as `v0.1.1`. The
version is derived from the latest git tag, so a tag must be a valid Python
version (no suffixes like `-beta`; use `rc1` or `b1` for pre-releases).

## License

Counterpunch is licensed under the GNU GPL v3 or the GNU LGPL v3, at your
option, as inherited from TruFont. See `COPYRIGHT`, `LICENSE.GPLv3` and
`LICENSE.LGPLv3`. Credits are in `THANKS`.