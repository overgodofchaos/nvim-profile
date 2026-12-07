#!/usr/bin/env bash
set -euo pipefail
SUDO=""; [ "$(id -u)" -eq 0 ] || SUDO="sudo"

$SUDO apt-get update
$SUDO apt-get install -y git curl wget tar gzip unzip ca-certificates \
  ripgrep fd-find build-essential python3-venv

# Debian names fd as fdfind
command -v fd >/dev/null || $SUDO ln -sf "$(command -v fdfind)" /usr/local/bin/fd

# Neovim + tree-sitter CLI, latest stable
curl -fsSLo /tmp/nvim.tar.gz https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
$SUDO rm -rf /opt/nvim-linux-x86_64
$SUDO tar -C /opt -xzf /tmp/nvim.tar.gz
$SUDO ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim

curl -fsSLo /tmp/ts.zip https://github.com/tree-sitter/tree-sitter/releases/latest/download/tree-sitter-cli-linux-x64.zip
unzip -o /tmp/ts.zip -d /tmp/ts
$SUDO install -m 755 /tmp/ts/tree-sitter /usr/local/bin/tree-sitter

command -v npm >/dev/null && echo "npm OK" || echo "WARN: npm not found (fnm) — pyright needs it"
echo "Done. Run nvim once to fetch plugins + tools."
