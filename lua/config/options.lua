-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_python3_provider = 0
if vim.loop.os_uname().sysname == "Darwin" then
  vim.g.node_host_prog = vim.fn.expand("~/.nvm/versions/node/v24.24.0/bin/neovim-node-host")
end

vim.opt.wrapscan = false
vim.opt.clipboard = "unnamedplus"

vim.filetype.add({
  pattern = {
    [".*.puml"] = "markdown",
  },
})
