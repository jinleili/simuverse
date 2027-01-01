#!/bin/bash
set -eu

cd "$(dirname "$0")"
cargo build --locked --profile wasm-release --target wasm32-unknown-unknown --bin simuverse

# 保留 Rust 函数名供 wasm-opt 重排，清理符号后再发布到 JS 默认加载的路径。
input="${CARGO_TARGET_DIR:-target}/wasm32-unknown-unknown/wasm-release/simuverse.wasm"
mkdir -p wasm
stage=$(mktemp -d wasm/.build.XXXXXX)
trap 'rm -rf "$stage"' EXIT

wasm-bindgen --no-typescript --out-dir "$stage" --web "$input"
wasm-opt -Oz --reorder-functions-by-name \
    --strip-debug --strip-dwarf --strip-producers --vacuum --remove-unused-names \
    "$stage/simuverse_bg.wasm" -o "$stage/optimized.wasm"
mv "$stage/optimized.wasm" "$stage/simuverse_bg.wasm"
brotli -Zk "$stage/simuverse_bg.wasm"
mv "$stage/simuverse.js" "$stage/simuverse_bg.wasm" "$stage/simuverse_bg.wasm.br" wasm/
