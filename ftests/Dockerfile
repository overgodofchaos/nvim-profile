FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV UV_INSTALL_DIR="/usr/local/bin"
ENV UV_NO_MODIFY_PATH=1 

# Install base system dependencies
RUN apt-get update && apt-get install -y \
    git curl wget tar gzip unzip ca-certificates sudo \
    ripgrep fd-find build-essential python3-venv jq \
    && ln -s $(command -v fdfind) /usr/local/bin/fd \
    && rm -rf /var/lib/apt/lists/*

# Install Neovim (latest stable)
RUN curl -fsSLo /tmp/nvim.tar.gz https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz \
    && tar -C /opt -xzf /tmp/nvim.tar.gz \
    && ln -s /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim \
    && rm /tmp/nvim.tar.gz

# Install tree-sitter CLI
RUN curl -fsSLo /tmp/ts.zip https://github.com/tree-sitter/tree-sitter/releases/latest/download/tree-sitter-cli-linux-x64.zip \
    && unzip -o /tmp/ts.zip -d /tmp/ts \
    && install -m 755 /tmp/ts/tree-sitter /usr/local/bin/tree-sitter \
    && rm -rf /tmp/ts*

# Install Node.js (for LSPs like pyright)
RUN curl -fsSLo /tmp/node.tar.xz https://nodejs.org/dist/v26.15.0/node-v26.15.0-linux-x64.tar.xz \
    && mkdir -p /opt/nodebin \
    && tar -C /opt/nodebin --strip-components=1 -xJf /tmp/node.tar.xz \
    && ln -s /opt/nodebin/bin/node /usr/local/bin/node \
    && ln -s /opt/nodebin/bin/npm /usr/local/bin/npm \
    && ln -s /opt/nodebin/bin/npx /usr/local/bin/npx \
    && rm /tmp/node.tar.xz

# Install uv
RUN curl -LsSf https://astral.sh/uv/install.sh | sh

# Setup global Neovim environment directory using XDG specs
ENV HOME=/nvim-env
ENV XDG_CONFIG_HOME=/nvim-env/config
ENV XDG_DATA_HOME=/nvim-env/data
ENV XDG_STATE_HOME=/nvim-env/state
ENV XDG_CACHE_HOME=/nvim-env/cache

RUN mkdir -p $XDG_CONFIG_HOME $XDG_DATA_HOME $XDG_STATE_HOME $XDG_CACHE_HOME

# Copy nvim profile
COPY . $XDG_CONFIG_HOME/nvim

# Pre-install plugins via lazy.nvim (headless mode)
RUN nvim --headless "+Lazy! sync" +qa \
    nvim --headless "+TSUpdateSync" +qa

# Clean up stale tree-sitter lock files, configure git, and set permissions
RUN rm -rf /nvim-env/cache/tree-sitter/lock && \
    git config --system --add safe.directory '*' && \
    chmod -R 777 /nvim-env

# Set default working directory
WORKDIR /target

# Use nvim as entrypoint so arguments are passed directly
ENTRYPOINT ["nvim"]
CMD ["."]

