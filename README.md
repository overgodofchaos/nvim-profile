# nvim-profile

## Install

### system
apt
```shell
sudo apt-get install -y git curl wget tar gzip unzip ca-certificates build-essential jq
```

### profile
```shell
git clone https://github.com/overgodofchaos/nvim-profile.git ~/.config/nvim
```

### nvim
deb
```
wget https://github.com/neovim/neovim-releases/releases/download/latest/nvim-linux-x86_64.deb
sudo apt install ./nvim-linux-x86_64.deb
```

binary
```
wget https://github.com/neovim/neovim-releases/releases/download/latest/nvim-linux-x86_64.tar.gz
sudo tar -xzf nvim-linux-x86_64.tar.gz -C /opt
sudo ln -s /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
```

### fd-find
apt
```shell
sudo apt-get install -y fd-find
sudo ln -s $(command -v fdfind) /usr/local/bin/fd
```

deb
```
wget https://github.com/sharkdp/fd/releases/download/v10.5.2/fd-musl_10.5.2_amd64.deb
sudo apt install ./fd-musl_10.5.2_amd64.deb
sudo ln -s $(which fdfind) /usr/local/bin/fd
```

binary
```shell
wget https://github.com/sharkdp/fd/releases/download/v10.5.2/fd-v10.5.2-x86_64-unknown-linux-gnu.tar.gz
tar -xzf fd-v10.5.2-x86_64-unknown-linux-gnu.tar.gz
sudo install fd-v10.5.2-x86_64-unknown-linux-gnu/fd /usr/local/bin/fd
```

### tree-sitter-cli

binary
```shell
wget https://github.com/tree-sitter/tree-sitter/releases/download/latest/tree-sitter-cli-linux-x64.zip
unzip tree-sitter-cli-linux-x64.zip
sudo install -m 755 tree-sitter /usr/local/bin/tree-sitter
```

### ripgrep
apt
```shell
sudo apt-get install -y ripgrep
```

binary
```shell
wget https://github.com/BurntSushi/ripgrep/releases/download/latest/ripgrep-16.0.0-x86_64-unknown-linux-musl.tar.gz
tar -xzf ripgrep-16.0.0-x86_64-unknown-linux-musl.tar.gz
sudo install -m 755 ripgrep-16.0.0-x86_64-unknown-linux-musl/rg /usr/local/bin/rg
```

### node\npm
bin
```shell
curl -fLSo node.tar.xz https://nodejs.org/dist/v26.14.0/node-v26.14.0-linux-x64.tar.xz
sudo mkdir /opt/nodebin
sudo tar -C /opt/nodebin --strip-components=1 -xJf node.tar.xz
sudo ln -s /opt/nodebin/bin/node /usr/local/bin/node
sudo ln -s /opt/nodebin/bin/npm /usr/local/bin/npm
sudo ln -s /opt/nodebin/bin/npx /usr/local/bin/npx
```

fnm
```shell
curl -o- https://fnm.vercel.app/install | bash
fnm install --use 26
```

### nerd fonts (on host)
https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/JetBrainsMono.zip

