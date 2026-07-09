#!/usr/bin/env -S once exec -- /bin/bash
# once needs "./build-android-package.sh"
# once input "../android/debug.keystore"
# once env "PATH"
# once env "ANDROID_HOME"
# once output "../android/build/app-debug.apk"
# once cwd ".."
set -euo pipefail

build_tools="$ANDROID_HOME/build-tools/35.0.0"
out="android/build"

"$build_tools/zipalign" -f 4 "$out/unsigned.apk" "$out/aligned.apk"
"$build_tools/apksigner" sign \
  --ks android/debug.keystore \
  --ks-pass pass:android --key-pass pass:android \
  --ks-key-alias androiddebugkey \
  --out "$out/app-debug.apk" \
  "$out/aligned.apk"
