return {
    "saghen/blink.cmp",
    version = "1.*", -- stable v1; fetches a prebuilt fuzzy binary, no Rust toolchain needed
    dependencies = { "rafamadriz/friendly-snippets" }, -- snippet collection
    opts = {
        keymap = { preset = "enter" },
        appearance = { nerd_font_variant = "mono" },
        completion = {
            documentation = { auto_show = true }, -- show docs next to the menu
        },
        sources = {
            default = { "lsp", "path", "snippets", "buffer" },
        },
        fuzzy = { implementation = "prefer_rust_with_warning" },
    },
    opts_extend = { "sources.default" },
}
