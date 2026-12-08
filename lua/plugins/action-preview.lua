return {
    "aznhe21/actions-preview.nvim",
    dependencies = { "nvim-telescope/telescope.nvim" },
    keys = {
        {
            "gra",
            function()
                require("actions-preview").code_actions()
            end,
            mode = { "n", "v" },
            desc = "Code actions (preview)",
        },
        {
            "<leader>ca",
            function()
                require("actions-preview").code_actions()
            end,
            mode = { "n", "v" },
            desc = "Code actions (preview)",
        },
    },
    config = function()
        require("actions-preview").setup({
            backend = { "telescope" },
        })
    end,
}
