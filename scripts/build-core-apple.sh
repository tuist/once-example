#!/usr/bin/env -S once exec -- bash
# once input "../core/src/**/*"
# once input "../core/Cargo.toml"
# once output "../core/target/aarch64-apple-ios-sim/release/libcore.a"
# once cwd ".."
set -euo pipefail

cargo build --release \
  --manifest-path core/Cargo.toml \
  --target aarch64-apple-ios-sim
