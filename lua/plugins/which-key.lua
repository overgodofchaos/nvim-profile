return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
        preset = "classic", -- full-width bottom panel, nano-like
        delay = 200, -- ms of hesitation before the popup shows
        spec = {
            { "<leader>l", group = "Lazy (plugins)" },
            { "<leader>f", group = "Find (telescope)" },
            { "gr", group = "LSP" },
            { "<leader>c", group = "Lint" },
            { "<leader>h", group = "Git hunks" },
            { "<leader>x", group = "Diagnostics / Trouble" },
        },
        plugins = {
            marks = true,
            registers = true,
            spelling = { enabled = true, suggestions = 20 },
        },
    },
    keys = {
        {
            "<leader>?",
            function()
                require("which-key").show({ global = true })
            end,
            desc = "Keymaps cheatsheet",
        },
    },
}
