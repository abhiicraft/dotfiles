#!/usr/bin/env bash
# ==============================================================
# LazyVim + Dotfiles Bootstrap Script for Ubuntu 24.04+
# ==============================================================
#
# This script installs all required dependencies for LazyVim and dotfiles:
# - curl, git, tar, fzf, ripgrep, fd (fd-find), tmux, wl-clipboard
# - Neovim (prebuilt latest stable version)
# - tree-sitter CLI (prebuilt latest version)
# - Starship prompt
# - LuaRocks
#
# Notes:
# - tree-sitter CLI >= 0.22 is required for nvim-treesitter parsers.
# - Neovim prebuilt ensures latest features and Tree-sitter ABI support.
# - `stow *` will symlink all dotfiles from the current directory to $HOME.
# ==============================================================

set -euo pipefail
export DEBIAN_FRONTEND=noninteractive

# ----------------------------
# 1. Install system dependencies
# ----------------------------
sudo apt update
sudo apt install -y \
    curl \
    git \
    tar \
    fzf \
    ripgrep \
    fd-find \
    tmux \
    wl-clipboard \
    lsb-release \
    ca-certificates \
    build-essential \
    luarocks

# ----------------------------
# 2. Install latest Neovim (prebuilt)
# ----------------------------
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
sudo rm -rf /opt/nvim-linux-x86_64
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
nvim --version

# ----------------------------
# 3. Install tree-sitter CLI (prebuilt)
# ----------------------------
TREE_SITTER_VERSION="0.26.1"
curl -LO "https://github.com/tree-sitter/tree-sitter/releases/download/v${TREE_SITTER_VERSION}/tree-sitter-linux-x64.gz"
gunzip -f tree-sitter-linux-x64.gz
chmod +x tree-sitter-linux-x64
sudo mv -f tree-sitter-linux-x64 /usr/local/bin/tree-sitter
tree-sitter --version

# ----------------------------
# 4. Install Starship prompt
# ----------------------------
curl -sS https://starship.rs/install.sh | sh

# ----------------------------
# 5. Apply dotfiles with stow
# ----------------------------
stow *

# ----------------------------
# 6. Cleanup
# ----------------------------
sudo apt autoremove -y

echo
echo "✅ Bootstrap complete! Open Neovim and run :Lazy to install plugins."
