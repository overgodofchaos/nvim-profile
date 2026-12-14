return {
    "nvim-zh/colorful-winsep.nvim",
    event = { "VeryLazy" },
    opts = {
        -- Border style: "single", "rounded", "bold", "double"
        border = "bold",
        -- Border color (remove this line to auto-detect from your colorscheme)
        highlight = "#7aa2f7",
        -- Filetypes where the border will not be drawn (NvimTree is enabled)
        excluded_ft = { "packer", "TelescopePrompt", "mason" },
    },
}
