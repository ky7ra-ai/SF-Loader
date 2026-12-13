#!/usr/bin/env bash
# Compiles patch/java/** (Java) to smali: javac -> D8 -> baksmali. Output: patch/smali/
# Needs: javac (JDK 11+), android.jar (API 34), D8 (r8.jar or jadx-*-all.jar), apktool.jar (bundles baksmali).
#   ANDROID_JAR=... D8_JAR=... APKTOOL_JAR=... ./make_smali.sh
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
: "${ANDROID_JAR:?path to android.jar}" "${D8_JAR:?path to r8.jar or jadx-all.jar}" "${APKTOOL_JAR:?path to apktool.jar}"
W="$(mktemp -d)"
mkdir -p "$W/classes" "$W/dex" "$W/bak"
javac --release 8 -Xlint:-options -cp "$ANDROID_JAR" -d "$W/classes" \
  $(find "$HERE/java" "$HERE/stubs" -name '*.java')
# only our classes go into the dex: the stubs stand in for the real, obfuscated app classes
CLASSES=$(cd "$W/classes" && find com/skyport/bundleworkshop -name 'Sf*.class' | sed "s#^#$W/classes/#")
java -cp "$D8_JAR" com.android.tools.r8.D8 --min-api 26 --lib "$ANDROID_JAR" --output "$W/dex" $CLASSES
rm -rf "$HERE/smali" && mkdir -p "$HERE/smali"
javac -cp "$APKTOOL_JAR" -d "$W/bak" "$HERE/tools/Bak.java"
jar cf "$W/in.zip" -C "$W/dex" classes.dex
java -cp "$APKTOOL_JAR:$W/bak" Bak "$W/in.zip" "$HERE/smali"
find "$HERE/smali" -name '*.smali' | sort
