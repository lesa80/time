#!/bin/bash
# Install this release without sudo. Optional argument: destination directory.
set -euo pipefail
fail() { echo "Vremya: $*" >&2; exit 1; }
[[ $(uname -s) == Darwin ]] || fail "macOS required"
[[ $(sw_vers -productVersion | cut -d. -f1) -ge 13 ]] || fail "macOS 13 or newer required"
[[ $# -le 1 ]] || fail "Usage: bash install.sh [directory]"
version=2.10.0
sha=046de871a8637707aeaa54b5510e370256b5f7867e63a4e74c8ff817bc06331b
archive="Vremya-$version-macOS-universal.zip"
destination=${1:-"$HOME/Applications"}
if [[ $# -eq 0 && -d /Applications/Время.app ]]; then
    destination=/Applications
fi
mkdir -p "$destination"
destination=$(cd "$destination" && pwd -P)
target="$destination/Время.app"
[[ -w "$destination" ]] || fail "Cannot write to $destination"
bundle_id() { /usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$1/Contents/Info.plist"; }
stage="$destination/.vremya-install"
mkdir -m 700 "$stage" || fail "Check for an active or interrupted installation in $stage"
cleanup() {
    if [[ -d "$stage/previous.app" && ! -e "$target" ]]; then
        mv "$stage/previous.app" "$target" || { echo "Backup: $stage/previous.app" >&2; return; }
    fi
    rm -rf "$stage"
}
trap cleanup EXIT
trap 'exit 1' HUP INT TERM
check_target() {
    [[ ! -L "$target" ]] || fail "Refusing to replace a symlink"
    if [[ -e "$target" ]]; then
        [[ $(bundle_id "$target") == local.raketa.polar.desktop ]] || fail "Another app occupies $target"
        if /usr/sbin/lsof -t "$target/Contents/MacOS/Vremya" >/dev/null 2>&1; then
            fail "Quit Время before updating"
        fi
    fi
}
check_target
curl -fSL --proto '=https' --proto-redir '=https' --retry 3 \
    "https://github.com/lesa80/time/releases/download/v$version/$archive" -o "$stage/$archive"
(cd "$stage" && printf '%s  %s\n' "$sha" "$archive" | shasum -a 256 -c -)
ditto -x -k "$stage/$archive" "$stage"
app="$stage/Время.app"
[[ $(bundle_id "$app") == local.raketa.polar.desktop ]] || fail "Wrong application"
[[ $(/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' "$app/Contents/Info.plist") == "$version" ]] || fail "Wrong version"
codesign --verify --deep --strict "$app"
check_target
if [[ -e "$target" ]]; then mv "$target" "$stage/previous.app"; fi
mv "$app" "$target"
echo "Installed Время $version at $target"
