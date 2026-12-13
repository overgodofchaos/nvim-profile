vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
    callback = function(args)
        if vim.bo[args.buf].buftype ~= "" then
            return
        end

        for _, buf in ipairs(vim.api.nvim_list_bufs()) do
            if
                buf ~= args.buf
                and vim.api.nvim_buf_is_valid(buf)
                and vim.bo[buf].buflisted
                and vim.api.nvim_buf_get_name(buf) == ""
                and not vim.bo[buf].modified
            then
                vim.api.nvim_buf_delete(buf, { force = false })
            end
        end
    end,
})
