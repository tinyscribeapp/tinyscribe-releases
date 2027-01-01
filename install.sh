#!/bin/sh
# Installs TinyScribe for macOS from the public releases repo.
#   /usr/bin/curl -fsSL <url-of-this-script> | sh
# Optional: TINYSCRIBE_VERSION=v0.1.0 (default: latest), TINYSCRIBE_DIR=<folder> (default: /Applications,
# or ~/Applications when /Applications is not writable).
# No sudo. It replaces TinyScribe.app in that folder and nothing else.
set -eu

REPO="vishnuchilamakuru/tinyscribe-releases"
BASE="${TINYSCRIBE_BASE:-https://github.com/$REPO/releases}"

die() { echo "tinyscribe install: $*" >&2; exit 1; }

# The macOS curl, not whichever curl is first on PATH (Anaconda and Homebrew builds often miss the
# certificates that antivirus or company proxies add to the system keychain).
if [ -x /usr/bin/curl ]; then CURL=/usr/bin/curl; else CURL=curl; fi
fetch() { "$CURL" -fsSL --retry 3 --retry-delay 2 --connect-timeout 15 -o "$2" "$1"; }

[ "$(uname -s)" = "Darwin" ] || die "TinyScribe is for macOS only"
# Under Rosetta uname reports x86_64 even on an Apple silicon Mac.
if [ "$(uname -m)" != "arm64" ] && [ "$(sysctl -n hw.optional.arm64 2>/dev/null || echo 0)" != "1" ]; then
  die "this build needs an Apple silicon Mac (M1 or newer). Intel is not supported yet"
fi
MAJOR="$(sw_vers -productVersion | cut -d. -f1)"
[ "$MAJOR" -ge 13 ] || die "needs macOS 13 or newer (this Mac has $(sw_vers -productVersion))"

VERSION="${TINYSCRIBE_VERSION:-}"
if [ -z "$VERSION" ]; then
  # /releases/latest redirects to /releases/tag/<version>
  VERSION="$("$CURL" -fsSLI --retry 3 --retry-delay 2 --connect-timeout 15 -o /dev/null -w '%{url_effective}' "$BASE/latest" | sed 's|.*/||')"
  case "$VERSION" in v[0-9]*) ;; *) die "could not find the latest version" ;; esac
fi
NUM="${VERSION#v}"
NAME="TinyScribe-$NUM.zip"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "Downloading TinyScribe $VERSION ..."
fetch "$BASE/download/$VERSION/$NAME" "$TMP/$NAME" || die "download failed. Check your connection or VPN and run the command again. Or download the zip from $BASE/tag/$VERSION"
fetch "$BASE/download/$VERSION/$NAME.sha256" "$TMP/$NAME.sha256" || die "checksum download failed"

echo "Checking the checksum ..."
( cd "$TMP" && shasum -a 256 -c "$NAME.sha256" >/dev/null ) || die "checksum does not match; nothing was installed"

ditto -x -k "$TMP/$NAME" "$TMP/out"
[ -d "$TMP/out/TinyScribe.app" ] || die "the download does not contain TinyScribe.app"
# The app is signed with a self-made certificate (no paid Apple account). Removing the download flag lets
# it open normally. Files fetched with curl normally carry none, this makes sure.
xattr -dr com.apple.quarantine "$TMP/out/TinyScribe.app" 2>/dev/null || true
codesign --verify --deep "$TMP/out/TinyScribe.app" 2>/dev/null || die "the app's signature is damaged; nothing was installed"

DEST="${TINYSCRIBE_DIR:-/Applications}"
if ! mkdir -p "$DEST" 2>/dev/null || [ ! -w "$DEST" ]; then DEST="$HOME/Applications"; mkdir -p "$DEST"; fi

if pgrep -f "$DEST/TinyScribe.app/Contents/MacOS/TinyScribe" >/dev/null 2>&1; then
  echo "Closing the running TinyScribe ..."
  pkill -f "$DEST/TinyScribe.app/Contents/MacOS/TinyScribe" || true; sleep 1
fi
rm -rf "$DEST/TinyScribe.app"
ditto "$TMP/out/TinyScribe.app" "$DEST/TinyScribe.app"

echo "Installed: $DEST/TinyScribe.app"
if [ -z "${TINYSCRIBE_NO_OPEN:-}" ]; then open "$DEST/TinyScribe.app"; fi
echo "The welcome tour will ask for three permissions (microphone, accessibility, keyboard). Hold Fn to dictate."
echo "Run the same command again to update."
