return {
    "nvim-telescope/telescope.nvim",
    version = "*", -- pin to the latest release tag, not bleeding-edge HEAD
    event = "VeryLazy",
    cmd = "Telescope", -- lazy-load when :Telescope is first used
    dependencies = {
        "nvim-lua/plenary.nvim", -- common Lua utility library, required
        { "nvim-telescope/telescope-fzf-native.nvim", build = "make" }, -- compile the native C sorter on install/update
        "nvim-telescope/telescope-ui-select.nvim",
    },
    keys = {
        { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
        { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live grep (text in project)" },
        { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Open buffers" },
        { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent files" },
        { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help pages" },
        { "<leader>fk", "<cmd>Telescope keymaps<cr>", desc = "Keymaps (searchable cheatsheet)" },
        {
            "<leader>/",
            "<cmd>Telescope current_buffer_fuzzy_find<cr>",
            desc = "Fuzzy search in buffer",
        },
        { "<leader>fd", "<cmd>Telescope diagnostics<cr>", desc = "Diagnostics" },
    },
    config = function()
        require("telescope").setup({})
        -- Enable the native fzf sorter if it compiled successfully
        pcall(require("telescope").load_extension, "fzf")
        pcall(require("telescope").load_extension, "ui-select")
    end,
}
