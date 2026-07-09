#!/usr/bin/env -S once exec -- /bin/bash
# once needs "./build-core-android.sh"
# once needs "./build-android-dex.sh"
# once input "../android/app/src/main/AndroidManifest.xml"
# once input "../android/debug.keystore"
# once fingerprint "$ANDROID_HOME/build-tools/35.0.0/aapt2 version"
# once env "PATH"
# once env "ANDROID_HOME"
# once output "../android/build/app-debug.apk"
# once cwd ".."
set -euo pipefail

android_jar="$ANDROID_HOME/platforms/android-35/android.jar"
build_tools="$ANDROID_HOME/build-tools/35.0.0"
out="android/build"

# Process the manifest and resources into a base APK.
"$build_tools/aapt2" link -o "$out/base.apk" -I "$android_jar" \
  --manifest android/app/src/main/AndroidManifest.xml \
  --min-sdk-version 24 --target-sdk-version 35

# Assemble: base APK + dex + the Rust shared library.
cp "$out/base.apk" "$out/unsigned.apk"
(cd "$out/dex" && zip -qX ../unsigned.apk classes.dex)

rm -rf "$out/pkg"
mkdir -p "$out/pkg/lib/arm64-v8a"
cp android/app/src/main/jniLibs/arm64-v8a/libcore.so "$out/pkg/lib/arm64-v8a/"
(cd "$out/pkg" && zip -qX ../unsigned.apk lib/arm64-v8a/libcore.so)

# Align and sign with the debug key.
"$build_tools/zipalign" -f 4 "$out/unsigned.apk" "$out/aligned.apk"
"$build_tools/apksigner" sign \
  --ks android/debug.keystore \
  --ks-pass pass:android --key-pass pass:android \
  --ks-key-alias androiddebugkey \
  --out "$out/app-debug.apk" \
  "$out/aligned.apk"
