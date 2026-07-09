#!/usr/bin/env -S once exec -- /bin/bash
# once needs "./build-core-android.sh"
# once needs "./build-android-dex.sh"
# once needs "./build-android-resources.sh"
# once env "PATH"
# once output "../android/build/unsigned.apk"
# once cwd ".."
set -euo pipefail

out="android/build"

# Start from the resource APK and drop in the dex and the Rust library.
cp "$out/base.apk" "$out/unsigned.apk"
(cd "$out/dex" && zip -qX ../unsigned.apk classes.dex)

rm -rf "$out/pkg"
mkdir -p "$out/pkg/lib/arm64-v8a"
cp android/app/src/main/jniLibs/arm64-v8a/libcore.so "$out/pkg/lib/arm64-v8a/"
(cd "$out/pkg" && zip -qX ../unsigned.apk lib/arm64-v8a/libcore.so)
