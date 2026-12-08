return {
    "folke/tokyonight.nvim",
    lazy = false, -- colorscheme must exist at startup
    priority = 1000, -- load before all other plugins
    config = function()
        vim.cmd.colorscheme("tokyonight-night")
    end,
}
