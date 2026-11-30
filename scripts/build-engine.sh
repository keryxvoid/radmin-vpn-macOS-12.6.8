#!/bin/zsh
set -euo pipefail
ROOT="${0:A:h:h}"
cd "$ROOT"
if [[ -x "$ROOT/build/toolchain/cargo/bin/cargo" ]]; then
    export CARGO_HOME="$ROOT/build/toolchain/cargo"
    export RUSTUP_HOME="$ROOT/build/toolchain/rustup"
    CARGO="$CARGO_HOME/bin/cargo"
else
    CARGO="$(command -v cargo)"
fi
export CARGO_ENCODED_RUSTFLAGS="$(python3 - "$ROOT"  "$ROOT/build/native-cargo-metadata.json"
