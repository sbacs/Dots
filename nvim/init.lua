-- bootstrap lazy.nvim if missing
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.loop or vim.uv).fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", lazypath
  })
end
vim.opt.rtp:prepend(lazypath)

-- minimal lazy setup: no LazyVim import, only your plugins
require("lazy").setup({
  spec = {
    { import = "plugins" }
  },
  defaults = {
    lazy = false,
    version = false,
  },
})

vim.o.termguicolors = true
vim.cmd("syntax enable")


-- Force load your local colorscheme file named "colors"
-- (it must be at ~/.config/nvim/colors/colors.vim)
pcall(vim.cmd, "colorscheme colors")


-- basic sensible options (add or modifica come vuoi)
vim.o.termguicolors = true
vim.o.number = true
vim.o.relativenumber = true
