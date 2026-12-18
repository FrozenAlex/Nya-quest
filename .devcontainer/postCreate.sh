#!/bin/bash
set -eu
git submodule update --init --recursive

# The base image only includes QPM1.
if ! command -v qpm2 >/dev/null; then
    archive=$(mktemp)
    trap 'rm -f "$archive"' EXIT
    wget -q https://github.com/QuestPackageManager/QPM.CLI/releases/download/bleeding2/qpm2-linux-x64.zip -O "$archive"
    mkdir -p "$HOME/.local/bin"
    unzip -o "$archive" qpm2 -d "$HOME/.local/bin"
    chmod +x "$HOME/.local/bin/qpm2"
    export PATH="$HOME/.local/bin:$PATH"
fi

qpm2 ndk resolve --download
qpm2 restore
