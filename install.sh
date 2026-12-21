#!/bin/sh
# Installs Margem on this Mac: downloads it, checks it, puts it in Applications and opens it (since 0.26).
# The landing page shows it as one line:   curl -fsSL <where this file lives> | sh
#
# The script downloads only the archive. Errors stay in Terminal. The launch argument lets the app distinguish
# this opening in its existing usage reports when they are enabled. It carries no identifier.
#
# Options (environment):  MARGEM_ZIP=<url or path>  MARGEM_DEST=<folder>  MARGEM_NO_OPEN=1 (the tests)
set -eu

ZIP_URL="${MARGEM_ZIP:-https://github.com/gabrielmouallem/margem-releases/releases/download/v0.52/Margem.zip}"
SHA256="7c72215d9146ba1fe561e7d3b476918de02f00071f62ec56971f4449de4bde91"
VERSION="0.52"

say() { printf '%s\n' "$*"; }
fail() {
  printf 'Margem: %s\n' "$2" >&2
  printf 'Need help? Email hello@mail.getmargem.com with just this code: Margem %s / %s\n' "$VERSION" "$1" >&2
  exit 1
}

[ "$(uname -s)" = "Darwin" ] || fail PLATFORM "Run this command on a Mac."
[ "$(uname -m)" = "arm64" ] || fail CHIP "Use a Mac with Apple silicon and a native Terminal session."
major="$(sw_vers -productVersion | cut -d. -f1)"
[ "$major" -ge 14 ] 2>/dev/null || fail MACOS "Margem needs macOS 14 or later (this Mac has $(sw_vers -productVersion))."

dest="${MARGEM_DEST:-/Applications}"
if [ ! -w "$dest" ]; then
  dest="$HOME/Applications"
  mkdir -p "$dest" || fail FOLDER "Check that you can write to your Applications folder."
fi

tmp="$(mktemp -d)" || fail TEMP "Could not create a temporary folder. Check the available disk space."
trap 'rm -rf "$tmp"' EXIT

say "Downloading Margem ${VERSION}..."
case "$ZIP_URL" in
  http*) curl -fL --progress-bar "$ZIP_URL" -o "$tmp/Margem.zip" || fail "DOWNLOAD-$?" "Download failed. Check your connection and try again." ;;
  *) cp "$ZIP_URL" "$tmp/Margem.zip" || fail ARCHIVE "Could not read the local ZIP. Check the file and try again." ;;
esac

case "$SHA256" in
  __*) ;;  # a copy of the script with no checksum written in (the tests)
  *)
    got="$(shasum -a 256 "$tmp/Margem.zip" | cut -d' ' -f1)"
    [ "$got" = "$SHA256" ] || fail CHECKSUM "The ZIP does not match this release. Nothing was installed. Download it again from getmargem.com."
    ;;
esac

ditto -x -k "$tmp/Margem.zip" "$tmp/unzipped" || fail UNZIP "Could not unpack the ZIP. Check the available space and download it again."
[ -d "$tmp/unzipped/Margem.app" ] || fail BUNDLE "Margem.app is missing from the ZIP. Download a fresh copy from getmargem.com."
codesign --verify --deep --strict "$tmp/unzipped/Margem.app" 2>/dev/null || fail SIGNATURE "The app's signature could not be verified. Nothing was installed. Contact support."

# The Margem being replaced quits first, if it is open (only that copy: a Margem elsewhere keeps running).
if pgrep -f "$dest/Margem.app/Contents/MacOS/Margem" >/dev/null 2>&1; then
  osascript -e 'tell application "Margem" to quit' >/dev/null 2>&1 || true
  sleep 1
fi
rm -rf "$dest/Margem.app" || fail REPLACE "Could not replace Margem. Quit the app and check your Applications folder permissions."
ditto "$tmp/unzipped/Margem.app" "$dest/Margem.app" || fail COPY "Could not copy Margem. Check disk space and Applications folder permissions."
# The mark only exists if the archive came from a browser and was passed in by hand; take it off this app only.
xattr -dr com.apple.quarantine "$dest/Margem.app" 2>/dev/null || true

say "Margem is in $dest."
if [ -z "${MARGEM_NO_OPEN:-}" ]; then
  open "$dest/Margem.app" --args --margem-installer || fail OPEN "Margem was copied, but macOS could not open it. Check the message in Finder or contact support."
  say "Look for Margem in the menu bar. The welcome window asks for Accessibility permission."
fi
