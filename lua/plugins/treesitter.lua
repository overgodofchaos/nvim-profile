return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false, -- this plugin does not support lazy-loading
    build = ":TSUpdate", -- update parsers automatically after plugin updates
    config = function()
        -- Install parsers (async; no-op if already installed)
        require("nvim-treesitter").install({
            "lua",
            "vim",
            "vimdoc",
            "bash",
            "python",
            "c",
            "json",
            "yaml",
            "toml",
            "markdown",
            "markdown_inline",
        })

        -- Highlighting is built into Neovim; we just start it per buffer
        vim.api.nvim_create_autocmd("FileType", {
            callback = function(args)
                -- pcall: silently skip filetypes without a parser
                pcall(vim.treesitter.start, args.buf)
            end,
        })
    end,
}
