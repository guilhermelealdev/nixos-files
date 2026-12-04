-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--




-- Set Space as your leader key (if not already set)
vim.g.mapleader = " "

-- Map <leader>cd to open the built-in netrw file explorer
vim.keymap.set("n", "<leader>cd", vim.cmd.Ex, { desc = "Open file explorer" })
