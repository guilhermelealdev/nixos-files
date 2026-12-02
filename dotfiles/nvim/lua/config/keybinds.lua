-- Set Space as your leader key (if not already set)
vim.g.mapleader = " "

-- Map <leader>cd to open the built-in netrw file explorer
vim.keymap.set("n", "<leader>cd", vim.cmd.Ex, { desc = "Open file explorer" })
