#!/bin/sh
# Installs Prism on a Mac or on Linux:  curl -fsSL https://helloodokai.github.io/prism/install.sh | sh
# It downloads the latest release from GitHub, puts it in your own folders (no sudo) and opens it.
set -eu
REL="https://github.com/helloodokai/prism/releases/latest/download"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
say() { printf '  %s\n' "$*"; }

case "$(uname -s)" in
Darwin)
  [ "$(uname -m)" = arm64 ] || { say "Prism needs a Mac with Apple silicon (M1 or later)."; exit 1; }
  say "Downloading Prism for macOS…"
  curl -fsSL "$REL/Prism-mac.zip" -o "$TMP/Prism.zip"
  ditto -x -k "$TMP/Prism.zip" "$TMP"
  DEST=/Applications; [ -w "$DEST" ] || { DEST="$HOME/Applications"; mkdir -p "$DEST"; }
  rm -rf "$DEST/Prism.app" && mv "$TMP/Prism.app" "$DEST/"
  say "Installed in $DEST/Prism.app"
  open "$DEST/Prism.app"
  ;;
Linux)
  case "$(uname -m)" in x86_64|amd64) ARCH=x86_64 ;; aarch64|arm64) ARCH=arm64 ;; *) say "No Linux build for $(uname -m) yet."; exit 1 ;; esac
  if ! (ldconfig -p 2>/dev/null | grep -q libwebkit2gtk-4.1); then
    say "Prism draws its window with WebKitGTK 4.1. Install it first:"
    say "  Debian/Ubuntu: sudo apt install libwebkit2gtk-4.1-0 libcurl4"
    say "  Fedora:        sudo dnf install webkit2gtk4.1"
    say "  Arch:          sudo pacman -S webkit2gtk-4.1"
    exit 1
  fi
  say "Downloading Prism for Linux ($ARCH)…"
  curl -fsSL "$REL/prism-linux-$ARCH.tar.gz" | tar -xz -C "$TMP"
  BIN="$HOME/.local/bin"; ICONS="$HOME/.local/share/icons/hicolor/512x512/apps"; APPS="$HOME/.local/share/applications"
  mkdir -p "$BIN" "$ICONS" "$APPS"
  install -m 755 "$TMP/prism/prism" "$BIN/prism"
  install -m 644 "$TMP/prism/icon.png" "$ICONS/prism.png"
  cat > "$APPS/prism.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=Prism
Comment=A mind map that a model grows as you touch it
Exec=$BIN/prism
Icon=prism
Categories=Office;Education;
DESKTOP
  say "Installed $BIN/prism, with a menu entry."
  nohup "$BIN/prism" >/dev/null 2>&1 &
  ;;
*)
  say "On Windows, run this in PowerShell instead:"
  say "  irm https://helloodokai.github.io/prism/install.ps1 | iex"
  exit 1
  ;;
esac
