#!/bin/sh
# Builds module.wasm from src/, views/ and strings/ with the thermo CLI ($THERMO, built by CI from leeguooooo/thermo).
set -eu
cd "$(dirname "$0")"
"$THERMO" dev build .
cp ".thermo-build/$(python3 -c 'import json;print(json.load(open("module.json"))["id"])')/module.wasm" module.wasm
