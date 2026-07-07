#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/../apple"
xcrun simctl boot booted >/dev/null 2>&1 || true
xcrun simctl install booted MyApp.app
xcrun simctl launch booted dev.tuist.onceexample
