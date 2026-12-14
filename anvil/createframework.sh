#!/bin/bash
set -e

rustup target add x86_64-apple-ios
rustup target add aarch64-apple-ios
rustup target add aarch64-apple-ios-sim

cargo build --target aarch64-apple-ios
cargo build --target x86_64-apple-ios
cargo build --target aarch64-apple-ios-sim

lipo -create \
  target/aarch64-apple-ios/debug/libanvil.a \
  target/x86_64-apple-ios/debug/libanvil.a \
  -output target/libanvil.a

lipo -create \
  target/aarch64-apple-ios-sim/debug/libanvil.a \
  target/x86_64-apple-ios/debug/libanvil.a \
  -output target/libanvil-sim.a
rm -rf -- Anvil.xcframework
xcodebuild -create-xcframework \
  -library target/aarch64-apple-ios/debug/libanvil.a -headers include/ \
  -library target/libanvil-sim.a -headers include/ \
  -output Anvil.xcframework

cargo install cbindgen
cbindgen --crate anvil --output include/anvil.h --lang c
cbindgen -l C -o target/anvil.h
