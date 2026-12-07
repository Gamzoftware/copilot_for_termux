#!/usr/bin/env bash

set -eo pipefail

CURRENT_DIR=$(pwd)
DIR_NAME=$(basename "$CURRENT_DIR")
COPILOT_HOME_DIR="$PREFIX/var/lib/proot-distro/containers/copilot/rootfs/root"

if [[ ! -d "$COPILOT_HOME_DIR/$DIR_NAME" ]]; then
    ln -s "$CURRENT_DIR" "$COPILOT_HOME_DIR/$DIR_NAME"
fi

proot-distro login copilot \
    -- bash -c 'cd -- "$1" && shift && "$HOME/.local/bin/copilot" "$@"' \
    bash "$DIR_NAME" "$@"
