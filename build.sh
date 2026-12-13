#!/usr/bin/env bash
# Usage: ./build.sh /path/to/SF2-Bundle-Workshop.apk
# Needs: java, apktool (>= 2.9), python3 (patch/smali is pre-generated; run patch/make_smali.sh after editing patch/java), and either apksigner+zipalign (Android build-tools)
# or uber-apk-signer. The original APK is NOT stored in this repository: bring your own copy.
set -euo pipefail
APK="${1:?give the path to your original SF2 Bundle Workshop APK}"
WORK="$(mktemp -d)"
HERE="$(cd "$(dirname "$0")" && pwd)"

apktool d -f -o "$WORK/src" "$APK"
python3 -I "$HERE/patch/apply_theme.py" "$WORK/src"
apktool b -o "$WORK/unsigned.apk" "$WORK/src"

# Sign with your own key (Android 11+ needs the v2 signature scheme).
# Example (Android build-tools):
#   zipalign -f -p 4 "$WORK/unsigned.apk" "$WORK/aligned.apk"
#   apksigner sign --ks my.keystore --out CrimsonDojo.apk "$WORK/aligned.apk"
echo "Unsigned APK: $WORK/unsigned.apk  (sign it before installing)"
