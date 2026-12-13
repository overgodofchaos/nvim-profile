return {
    "echasnovski/mini.bufremove",
    version = "*",
    keys = {
        {
            "<leader>w",
            function()
                require("mini.bufremove").delete(0, false)

                local bufs = vim.fn.getbufinfo({ buflisted = 1 })
                local no_buffers_left = false

                if #bufs == 0 then
                    no_buffers_left = true
                elseif #bufs == 1 and bufs[1].name == "" then
                    local lines = vim.api.nvim_buf_get_lines(bufs[1].bufnr, 0, -1, false)
                    if #lines == 0 or (#lines == 1 and lines[1] == "") then
                        no_buffers_left = true
                    end
                end

                if no_buffers_left then
                    local api = require("nvim-tree.api")
                    if api.tree.is_visible() then
                        api.tree.focus()
                    else
                        vim.cmd("qall")
                    end
                end
            end,
            desc = "Close buffer",
        },
    },
}
