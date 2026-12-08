return {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    opts = {
        ensure_installed = {
            "stylua",
            -- other non-LSP tools go here later, e.g. "shfmt", "prettier"
        },
        run_on_start = true,
    },
}
