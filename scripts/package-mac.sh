#!/bin/sh
# Builds Prism.app, signs it with a Developer ID and zips it as dist/Prism-mac.zip.
#   VOWC          the Vow compiler (default: vowc on the PATH)
#   SIGN_ID       the signing identity (default: the first "Developer ID Application" in the keychain)
#   NOTARY_PROFILE  a notarytool keychain profile; when set the zip is notarized and the app stapled
set -eu
cd "$(dirname "$0")/.."
VOWC="${VOWC:-vowc}"
SIGN_ID="${SIGN_ID:-$(security find-identity -v -p codesigning | sed -n 's/.*"\(Developer ID Application:[^"]*\)".*/\1/p' | head -1)}"
[ -n "$SIGN_ID" ] || { echo "No Developer ID Application identity found; set SIGN_ID." >&2; exit 1; }
rm -rf dist && mkdir -p dist
"$VOWC" build main.vow --app --release -o dist/Prism.app
codesign --force --deep --options runtime --timestamp --sign "$SIGN_ID" dist/Prism.app
codesign --verify --strict --verbose=1 dist/Prism.app
ditto -c -k --keepParent dist/Prism.app dist/Prism-mac.zip
if [ -n "${NOTARY_PROFILE:-}" ]; then
  xcrun notarytool submit dist/Prism-mac.zip --keychain-profile "$NOTARY_PROFILE" --wait
  xcrun stapler staple dist/Prism.app
  rm dist/Prism-mac.zip && ditto -c -k --keepParent dist/Prism.app dist/Prism-mac.zip
fi
echo "dist/Prism-mac.zip"
