-- Clear search highlight
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- Window navigation without the Ctrl-W prefix
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Window left" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Window down" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Window up" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- Dedent with Shift-Tab in insert mode
vim.keymap.set("i", "<S-Tab>", "<C-d>", { noremap = true, silent = true })

-- Plugin manager (group label is declared in the which-key spec)
vim.keymap.set("n", "<leader>ll", "<cmd>Lazy<CR>", { desc = "Plugin manager UI" })
vim.keymap.set("n", "<leader>lu", "<cmd>Lazy update<CR>", { desc = "Update all plugins" })
vim.keymap.set("n", "<leader>ls", "<cmd>Lazy sync<CR>", { desc = "Sync: install/update/clean" })

vim.keymap.set("i", "<C-BS>", "<C-w>", { desc = "Delete word backwards" })
vim.keymap.set("i", "<C-Del>", "<C-o>dw", { desc = "Delete word forward" })

-- Buffers
vim.keymap.set("n", "<S-l>", ":BufferLineCycleNext<CR>", { silent = true })
vim.keymap.set("n", "<S-h>", ":BufferLineCyclePrev<CR>", { silent = true })
vim.keymap.set("n", "<leader>x", ":bdelete<CR>", { silent = true })
