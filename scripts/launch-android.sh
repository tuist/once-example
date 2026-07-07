#!/usr/bin/env bash
set -euo pipefail

export ANDROID_HOME="${ANDROID_HOME:-$HOME/Library/Android/sdk}"
adb="$ANDROID_HOME/platform-tools/adb"
root="$(cd "$(dirname "$0")/.." && pwd)"

"$adb" wait-for-device
"$adb" install -r "$root/android/app/build/outputs/apk/debug/app-debug.apk"
"$adb" shell am start -n dev.tuist.onceexample/.MainActivity
