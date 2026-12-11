return {
    "Pocco81/auto-save.nvim",
    event = { "InsertLeave", "TextChanged", "CursorHold" },
    opts = {
        -- Save when leaving insert mode, after text changes,
        -- after cursor idle, and on window focus changes.
        triggers = { "InsertLeave", "TextChange", "CursorHold", "FocusGained", "FocusLost" },
        debounce_delay = 500,
        -- Silent: don't echo "AUTOSAVE" into the command line
        execution_message = {
            enabled = true,
            message = function()
                return ""
            end,
        },
        condition = function(buf)
            -- Skip unnamed, readonly, non-modifiable, and unmodified buffers
            return vim.bo[buf].modified
                and vim.bo[buf].buftype == ""
                and vim.bo[buf].modifiable
                and not vim.bo[buf].readonly
        end,
    },
}
