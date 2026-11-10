-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local map = vim.keymap.set

--普通模式
map("n", "<C-a>", "<esc>ggVG")
map("n", "<A-s>", "<C-w>v") --水平分屏
map("n", "<A-S>", "<C-w>s") --垂直分割
map("n", "<A-up>", "<C-w><up>")
map("n", "<A-down>", "<C-w><down>")
map("n", "<A-left>", "<C-w><left>")
map("n", "<A-right>", "<C-w><right>")
map("n", "<leader>C", "<cmd>close<cr>")
map("n", "<C-/>", function()
  Snacks.terminal()
end, { desc = "terminal (cwd)" })
map("n", "<leader>se", function()
  Snacks.picker.icons()
end, { desc = "Icons" })
map("n", "<A-o>", "<cmd>vsplit +Yazi<cr>") --水平分屏打开文件
map("n", "<A-O>", "<cmd>split +Yazi<cr>") --竖直分屏打开文件

--插入模式
--可视模式
--所有模式
