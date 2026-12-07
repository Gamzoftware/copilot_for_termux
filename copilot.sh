#!/usr/bin/env bash

args=$@
set -e pipefail

CURRENT_DIR=$(pwd)
DIR_NAME=$(basename "$CURRENT_DIR")
COPILOT_HOME_DIR="$PREFIX/var/lib/proot-distro/containers/copilot/rootfs/root"

if [[ ! -d "$COPILOT_HOME_DIR/$DIR_NAME" ]]; then
    ln -s "$CURRENT_DIR" "$COPILOT_HOME_DIR/$DIR_NAME"
fi

proot-distro login copilot \
    -- bash -c "cd \"$DIR_NAME\" && \$HOME/.local/bin/copilot ${args[*]}"
