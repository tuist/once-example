#!/usr/bin/env -S once exec -- bash
# once input "../android/app/src/main/**/*"
# once input "../android/app/build.gradle.kts"
# once input "../android/build.gradle.kts"
# once input "../android/settings.gradle.kts"
# once input "../android/gradle.properties"
# once output "../android/app/build/outputs/apk/debug/app-debug.apk"
# once env "ANDROID_HOME"
# once env "PATH"
# once cwd "../android"
set -euo pipefail

gradle :app:assembleDebug --no-daemon
