#!/usr/bin/env bash

set -e pipefail
WORK_DIR=$(cd -- "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
# Remove the existing copilot installation if it exists
if [[ -n $(proot-distro ls -q | grep copilot) ]]; then
    read -p "copilot is already installed, do you want to reinstall it? (y/n) " reinstall
    if [[ $reinstall != "y" && $reinstall != "Y" ]]; then
        echo "Exiting installation."
        exit 0
    fi
    proot-distro remove copilot
fi

# Install copilot container
proot-distro install --name copilot debian
# Update and install dependencies
proot-distro login copilot \
    -- bash -c 'apt update && apt -y dist-upgrade && \
    apt install -y \
    build-essential \
    curl \
    ca-certificates \
    libssl3'
# Install copilot
proot-distro login copilot \
    -- bash -c 'export PREFIX="$HOME/.local" && \
    curl -fsSL https://gh.io/copilot-install | bash && \
    echo "export PATH=\"\$HOME/.local/bin:\$PATH\"" >> ~/.bashrc' \
    </dev/null \
    >/dev/null
echo "alias copilot=\"$WORK_DIR/copilot.sh\"" >>"$HOME/.bashrc"
source "$HOME/.bashrc"

echo "Installation complete. You can now use the 'copilot' command."
