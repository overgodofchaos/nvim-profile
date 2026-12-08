return {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = {
        focus = true,
        win = { position = "bottom", size = { height = 15 } },
    },
    keys = {
        { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics (project)" },
        {
            "<leader>xX",
            "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
            desc = "Diagnostics (buffer)",
        },
        { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix list" },
        { "<leader>xl", "<cmd>Trouble loclist toggle<cr>", desc = "Location list" },
        { "grr", "<cmd>Trouble lsp_references toggle<cr>", desc = "LSP references (Trouble)" },
    },
}
