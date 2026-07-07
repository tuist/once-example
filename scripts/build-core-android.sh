#!/usr/bin/env -S once exec -- bash
# once input "../core/src/**/*"
# once input "../core/Cargo.toml"
# once output "../android/app/src/main/jniLibs/arm64-v8a/libcore.so"
# once env "ANDROID_NDK_HOME"
# once cwd ".."
set -euo pipefail

bin="$(echo "$ANDROID_NDK_HOME"/toolchains/llvm/prebuilt/*/bin)"
api=24

export CC_aarch64_linux_android="$bin/aarch64-linux-android${api}-clang"
export AR_aarch64_linux_android="$bin/llvm-ar"
export CARGO_TARGET_AARCH64_LINUX_ANDROID_LINKER="$bin/aarch64-linux-android${api}-clang"

cargo build --release \
  --manifest-path core/Cargo.toml \
  --target aarch64-linux-android

mkdir -p android/app/src/main/jniLibs/arm64-v8a
cp core/target/aarch64-linux-android/release/libcore.so \
  android/app/src/main/jniLibs/arm64-v8a/libcore.so
