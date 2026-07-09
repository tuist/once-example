#!/usr/bin/env -S once exec -- /bin/bash
# once input "../android/app/src/main/java/**/*"
# once fingerprint "kotlinc -version 2>&1"
# once env "PATH"
# once env "ANDROID_HOME"
# once output "../android/build/dex/classes.dex"
# once cwd ".."
set -euo pipefail

android_jar="$ANDROID_HOME/platforms/android-35/android.jar"
build_tools="$ANDROID_HOME/build-tools/35.0.0"
stdlib="$(dirname "$(dirname "$(command -v kotlinc)")")/lib/kotlin-stdlib.jar"

mkdir -p android/build
kotlinc -classpath "$android_jar" -jvm-target 21 \
  -d android/build/classes.jar \
  android/app/src/main/java/dev/tuist/onceexample/*.kt

mkdir -p android/build/dex
"$build_tools/d8" --release --min-api 24 --lib "$android_jar" \
  --output android/build/dex \
  android/build/classes.jar "$stdlib"
