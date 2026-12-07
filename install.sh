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
green="\033[0;32m"
reset="\033[0m"
echo -e "${green}Installing Copilot ...${reset}"
proot-distro login copilot \
    -- bash -o pipefail -c 'export PREFIX="$HOME/.local" && \
    curl -fsSL https://gh.io/copilot-install | bash && \
    echo "export PATH=\"\$HOME/.local/bin:\$PATH\"" >> ~/.bashrc'
echo "alias copilot=\"$WORK_DIR/copilot.sh\"" >>"$HOME/.bashrc"

echo -e "${green}Installation complete!${reset}!"
echo "Open a new termux session or run 'source ~/.bashrc' to use the 'copilot' command."
exit 0
