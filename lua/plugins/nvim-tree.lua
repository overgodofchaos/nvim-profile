return {
    "nvim-tree/nvim-tree.lua",
    version = "*",
    lazy = false,
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- file icons (needs Nerd Font)
    cmd = { "NvimTreeToggle", "NvimTreeFocus", "NvimTreeFindFile" },
    keys = {
        { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "Explorer (file tree)" },
        { "<leader>o", "<cmd>NvimTreeFindFile<cr>", desc = "Reveal current file in tree" },
    },
    opts = {
        view = { width = 32 },
        renderer = { group_empty = true }, -- collapse chains of empty folders
        filters = { dotfiles = false }, -- show dotfiles in the tree
    },
}
