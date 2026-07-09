#!/usr/bin/env bash
# Build the whole graph. Each app build declares the core it depends on with
# `# once needs`, so running an app build runs its core build first, through
# the same cache. Unchanged work is restored instead of rebuilt.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"

"$here/build-apple-app.sh"
"$here/build-android-sign.sh"
