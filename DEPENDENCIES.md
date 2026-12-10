#apt
git curl wget tar gzip unzip ca-certificates build-essential jq

# nvim
deb
```
wget https://github.com/neovim/neovim-releases/releases/download/v0.13.0/nvim-linux-x86_64.deb
sudo apt install ./nvim-linux-x86_64.deb
```

binary
```
wget https://github.com/neovim/neovim-releases/releases/download/v0.13.0/nvim-linux-x86_64.tar.gz
sudo tar -xzf nvim-linux-x86_64.tar.gz -C /opt
sudo ln -s /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
```

# fd-find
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

# tree-sitter-cli
```shell
wget https://github.com/tree-sitter/tree-sitter/releases/download/v0.27.2/tree-sitter-cli-linux-x64.zip
unzip tree-sitter-cli-linux-x64.zip
sudo install -m 755 tree-sitter /usr/local/bin/tree-sitter
```

# ripgrep
```shell
wget https://github.com/BurntSushi/ripgrep/releases/download/16.0.0/ripgrep-16.0.0-x86_64-unknown-linux-musl.tar.gz
tar -xzf ripgrep-16.0.0-x86_64-unknown-linux-musl.tar.gz
sudo install -m 755 ripgrep-16.0.0-x86_64-unknown-linux-musl/rg /usr/local/bin/rg
```

# node\npm
bin
```shell
curl -fLSo node.tar.xz https://nodejs.org/dist/v26.14.0/node-v26.14.0-linux-x64.tar.xz
sudo mkdir /opt/nodebin
sudo tar -C /opt/nodebin --strip-components=1 -xJf node.tar.xz
sudo ln -s /opt/nodebin/bin/node /usr/local/bin/node
sudo ln -s /opt/nodebin/bin/npm /usr/local/bin/npm
```

fnm
```shell
curl -o- https://fnm.vercel.app/install | bash
fnm install --use 26
```






nerd_font: on host (https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/JetBrainsMono.zip)

