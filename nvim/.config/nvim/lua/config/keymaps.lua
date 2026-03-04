-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

map("i", "jk", "<ESC>")
map("i", "<C-h>", "<Left>", { desc = "Move cursor left" })
map("i", "<C-l>", "<Right>", { desc = "Move cursor right" })
map({ "n", "x" }, "x", '"_x', { desc = "Delete char into void" })
map({ "n", "x" }, "X", '"_x', { desc = "Delete char into void" })
map({ "n", "x" }, "<Del>", '"_x', { desc = "Delete char into void" })
map("n", "<C-c>", ":%y<CR>", { desc = "Yank whole file" })
map("x", "<C-c>", '"+y', { desc = "Yank selection" })

-- in lua/config/keymaps.lua or a LazyVim plugin config
map({ "n", "v" }, "=", function()
  require("conform").format({ async = true, lsp_fallback = true })
end, { desc = "Format buffer or selection" })

--primeagen remap
map("x", "<leader>p", [["_dP]], { desc = "Paste over (keep register)" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("n", "<C-d>", "<C-d>zz", { desc = "Page down + center" })
map("n", "<C-u>", "<C-u>zz", { desc = "Page up + center" })

-- map for quick fix back and forth
map("n", "<M-j>", "<cmd>cnext<CR>")
map("n", "<M-k>", "<cmd>cprev<CR>")

-- nvim-tmux-navigation plugin default keymap
local tmux = require("nvim-tmux-navigation")
map("n", "<C-h>", tmux.NvimTmuxNavigateLeft, { desc = "Tmux Navigate Left" })
map("n", "<C-j>", tmux.NvimTmuxNavigateDown, { desc = "Tmux Navigate Down" })
map("n", "<C-k>", tmux.NvimTmuxNavigateUp, { desc = "Tmux Navigate Up" })
map("n", "<C-l>", tmux.NvimTmuxNavigateRight, { desc = "Tmux Navigate Right" })
map("n", "<C-\\>", tmux.NvimTmuxNavigateLastActive, { desc = "Tmux Last Active" })
map("n", "<C-Space>", tmux.NvimTmuxNavigateNext, { desc = "Tmux Next" })

-- Disable the default <leader>cS
vim.keymap.del("n", "<leader>cS")

-- Rebind <leader>cS to open Trouble references at bottom
map("n", "<leader>cS", "<cmd>Trouble lsp_references toggle focus=true position=bottom<cr>", {
  desc = "LSP References (Trouble bottom)",
})
