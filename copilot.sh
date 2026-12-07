#!/usr/bin/env bash

set -e pipefail

CURRENT_DIR=$(pwd)
DIR_NAME=$(basename "$CURRENT_DIR")
COPILOT_HOME_DIR="$PREFIX/var/lib/proot-distro/containers/copilot/rootfs/root"

if [[ -d "$COPILOT_HOME_DIR/$DIR_NAME" ]]; then
    rm -rf "$COPILOT_HOME_DIR/$DIR_NAME"
fi

ln -s "$CURRENT_DIR" "$COPILOT_HOME_DIR/$DIR_NAME"
proot-distro login copilot -- bash -c "cd $DIR_NAME && \$HOME/.local/bin/copilot"
