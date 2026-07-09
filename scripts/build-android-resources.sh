#!/usr/bin/env -S once exec -- /bin/bash
# once input "../android/app/src/main/AndroidManifest.xml"
# once env "PATH"
# once env "ANDROID_HOME"
# once output "../android/build/base.apk"
# once cwd ".."
set -euo pipefail

android_jar="$ANDROID_HOME/platforms/android-35/android.jar"
build_tools="$ANDROID_HOME/build-tools/35.0.0"

mkdir -p android/build
"$build_tools/aapt2" link -o android/build/base.apk -I "$android_jar" \
  --manifest android/app/src/main/AndroidManifest.xml \
  --min-sdk-version 24 --target-sdk-version 35
