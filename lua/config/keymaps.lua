-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

-- unset lazy keybindings
vim.keymap.del("n", "<c-h>")
vim.keymap.del("n", "<c-j>")
vim.keymap.del("n", "<c-k>")
vim.keymap.del("n", "<c-l>")
vim.keymap.set(
  "n",
  "<C-l>",
  "<Cmd>nohlsearch<Bar>diffupdate"
    .. '<Bar>call nvim_buf_clear_namespace(0, nvim_create_namespace("nvim.multicursor"), 0, -1)'
    .. "<Bar>normal! <C-L><CR>",
  { desc = "Redraw / Clear Search / Clear Multicursors" }
)
vim.keymap.del({ "n", "s" }, "<esc>")
map("n", "<esc>", "<esc>:noh<cr>", { silent = true })

-- Faster shifting
map("n", "<Left>", "zH", { desc = "Shift Left", silent = true })
map("n", "<Right>", "zL", { desc = "Shift Right", silent = true })

-- Smooth Scroll
map({ "n", "x" }, "<C-k>", function()
  local neoscroll = require("neoscroll")
  neoscroll.ctrl_u({ duration = 200 })
end, { silent = true })
map({ "n", "x" }, "<C-j>", function()
  local neoscroll = require("neoscroll")
  neoscroll.ctrl_d({ duration = 200 })
end, { silent = true })
map({ "n", "x" }, "<Up>", function()
  local neoscroll = require("neoscroll")
  neoscroll.scroll(-0.1, { move_cursor = false, duration = 50 })
end, { silent = true })
map({ "n", "x" }, "<Down>", function()
  local neoscroll = require("neoscroll")
  neoscroll.scroll(0.1, { move_cursor = false, duration = 50 })
end, { silent = true })

------------------------------------------------------------------------------------------------------------------------
-- Abbreviations
------------------------------------------------------------------------------------------------------------------------

-- Code signature
vim.cmd("inoreabbrev @@ Alejandro Alvarado <alejandro.alvarado0650144@gmail.com>")
-- Quick Grep and Location/Quickfix List opens
vim.cmd(
  "cnoreabbrev <expr> grep v:lua.CommandAbbreviation('grep', \"silent grep  \\| copen<left><left><left><left><left><left><left><left>\")"
)
vim.cmd(
  "cnoreabbrev <expr> lgrep v:lua.CommandAbbreviation('lgrep', \"silent lgrep  <C-r>=expand('%:p')<cr> \\| lopen<C-b><right><right><right><right><right><right><right><right><right><right><right><right><right>\")"
)
vim.cmd("cnoreabbrev _ml -U")
vim.cmd("cnoreabbrev _mla -U --multiline-dotall")
vim.cmd("cnoreabbrev _r10 <left>.{0,10}?")
vim.cmd("cnoreabbrev _r20 <left>.{0,20}?")
vim.cmd("cnoreabbrev _r50 <left>.{0,50}?")
vim.cmd("cnoreabbrev _r100 <left>.{0,100}?")
-- Non Greedy *
vim.cmd("cnoreabbrev *? <left>\\{-}<C-r>=v:lua.EatChar('\\s')<cr>")
-- Always open help in new tab
vim.cmd("cnoreabbrev <expr> tah v:lua.CommandAbbreviation('tah', 'tab help') . ' '")
-- Change filetype
vim.cmd("cnoreabbrev <expr> ft v:lua.CommandAbbreviation('ft', 'set ft=')")
-- Diff files in window
vim.cmd("cnoreabbrev <expr> wdt v:lua.CommandAbbreviation('wdt', 'windo diffthis')")

------------------------------------------------------------------------------------------------------------------------
-- Options
------------------------------------------------------------------------------------------------------------------------

map("n", "<leader>uv", "<cmd>DiagnosticsToggleVirtualText<cr>", { desc = "Toggle Virtual Text" })
map("n", "<leader>uW", ":set wrapscan!<cr>:set wrapscan?<cr>", { desc = "Toggle Wrap Scan" })
map("n", "<leader>ua", function()
  vim.g.autosave_enabled = not vim.g.autosave_enabled
  if vim.g.autosave_enabled then
    vim.notify("Autosave enabled", vim.log.levels.INFO)
  else
    vim.notify("Autosave disabled", vim.log.levels.INFO)
  end
end, { desc = "Toggle Autosave" })

------------------------------------------------------------------------------------------------------------------------
-- Splits/Windows
------------------------------------------------------------------------------------------------------------------------

-- Tab split
map("n", "st", ":tab split<cr>", { desc = "Split Tab", silent = true })

-- Vertical split
map("n", "sv", "<C-w>v", { desc = "Split Vertical", silent = true })

-- Horizontal split
map("n", "ss", "<C-w>s", { desc = "Split Horizontal", silent = true })

-- Close split
map("n", "sc", "<C-w>c", { desc = "Close Split", silent = true })

-- Move between windows easily
map("n", "sk", "<C-w><C-k>", { desc = "Go to Upper Window", silent = true })
map("n", "sj", "<C-w><C-j>", { desc = "Go to Lower Window", silent = true })
map("n", "sl", "<C-w><C-l>", { desc = "Go to Left Window", silent = true })
map("n", "sh", "<C-w><C-h>", { desc = "Go to Right Window", silent = true })

------------------------------------------------------------------------------------------------------------------------
-- Buffers
------------------------------------------------------------------------------------------------------------------------

-- Move between buffers easily
map("n", "su", ":bprevious<cr>", { desc = "Prev Buffer", silent = true })
map("n", "si", ":bnext<cr>", { desc = "Next Buffer", silent = true })

-- Quickly delete buffer
map("n", "sd", ":bdelete<cr>", { desc = "Delete Buffer", silent = true })

-- Close all other buffers
map("n", "sD", ":BufferLineCloseOthers<cr>", { desc = "Close Other Buffers", silent = true })
map("n", "sH", ":BufferLineCloseLeft<cr>", { desc = "Close Left Buffers", silent = true })
map("n", "sL", ":BufferLineCloseRight<cr>", { desc = "Close Right Buffers", silent = true })

------------------------------------------------------------------------------------------------------------------------
-- Tabs
------------------------------------------------------------------------------------------------------------------------

-- Move between tabs easily
map("n", "so", "gt", { desc = "Next Tab", silent = true })
map("n", "sy", "gT", { desc = "Prev Tab", silent = true })
-- Move a window into a new tabpage
map("n", "<leader>!", "<C-w>T", { desc = "Move Window to New Tab", silent = true })
-- Move tabs around
map("n", "<leader>tj", ":-1tabm<cr>", { desc = "Move Tab Left", silent = true })
map("n", "<leader>tk", ":+1tabm<cr>", { desc = "Move Tab Right", silent = true })
-- Create a new tab at the end
map("n", "<leader>tn", ":tabnew<cr>:tabmove<cr>", { desc = "Create New Tab", silent = true })
-- Create a new scratch buffer tab at the end
map(
  "n",
  "<leader>tN",
  ":tabnew +setl\\ buftype=nofile<cr>:tabmove<cr>",
  { desc = "Create New Scratch Tab", silent = true }
)
-- Close the tab
map("n", "<leader>tc", ":tabclose<cr>", { desc = "Close Tab", silent = true })

------------------------------------------------------------------------------------------------------------------------
-- Search
------------------------------------------------------------------------------------------------------------------------

-- Visual mode pressing * or # searches for the current selection
map({ "x", "v" }, "*", ":call v:lua.GetSelectedText()<cr>/<C-R>=@/<cr><cr>N", { silent = true })
map({ "x", "v" }, "#", ":call v:lua.GetSelectedText()<cr>?<C-R>=@/<cr><cr>N", { silent = true })

-- Maintain position when you hit * or #
map("n", "*", ":keepjumps normal! *N<cr>", { silent = true })
map("n", "g*", ":keepjumps normal! g*N<cr>", { silent = true })
map("n", "#", ":keepjumps normal! #N<cr>", { silent = true })
map("n", "g#", ":keepjumps normal! g#N<cr>", { silent = true })

-- Center cursor when searching
map("n", "n", "nzzzv", { silent = true })
map("n", "N", "Nzzzv", { silent = true })

------------------------------------------------------------------------------------------------------------------------
-- Folds
------------------------------------------------------------------------------------------------------------------------

-- Fold everything except fold under cursor
map("n", "zu", "zMzvzczOzt", { desc = "Fold Other", silent = true })

------------------------------------------------------------------------------------------------------------------------
-- Multicursors
------------------------------------------------------------------------------------------------------------------------

map("n", "QQ", "q=", { desc = "Multi cursor toggle follow mode", silent = true, remap = false })
map("n", "<C-n>", "Qn", { desc = "Multi cursor add Next", silent = true, remap = false })
map("n", "QA", function()
  return ":g/" .. vim.fn.getreg("/") .. "/norm! nQ<cr>"
end, { expr = true, desc = "Multi cursor add all", remap = false })
map("n", "Qa", function()
  MultiCursorAlign()
end, { desc = "Multi cursor align", silent = true, remap = false })
