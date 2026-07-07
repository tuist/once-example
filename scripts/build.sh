#!/usr/bin/env bash
# Build the whole graph. Each step runs through Once, so unchanged work is
# restored from cache instead of rebuilt. The cores come first; the app
# builds declare the core outputs as inputs, so they rebuild only when the
# core they link against changes.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"

"$here/build-core-apple.sh"
"$here/build-core-android.sh"
"$here/build-apple-app.sh"
"$here/build-android-app.sh"
