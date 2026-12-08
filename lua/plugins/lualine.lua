-- Show attached LSP client names in the statusline
local function lsp_names()
    local clients = vim.lsp.get_clients({ bufnr = 0 })
    if #clients == 0 then
        return ""
    end
    local names = {}
    for _, c in ipairs(clients) do
        names[#names + 1] = c.name
    end
    return " " .. table.concat(names, ", ")
end

return {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
        options = { theme = "auto", globalstatus = true },
        sections = {
            lualine_a = { "mode" },
            lualine_b = { "branch", "diff", "diagnostics" },
            lualine_c = { { "filename", path = 1 } },
            lualine_x = { lsp_names, "filetype" },
            lualine_y = { "progress" },
            lualine_z = { "location" },
        },
    },
}
