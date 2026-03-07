-- lazy.lua — bootstrap lazy.nvim and configure LazyVim.
-- Based on https://www.lazyvim.org/installation

-- Leader keys must be set BEFORE lazy.nvim loads so that any plugin that
-- reads vim.g.mapleader at load time sees the correct value.
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Bootstrap lazy.nvim if not already installed
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    -- LazyVim core: loads lazyvim's bundled plugin specs
    { "LazyVim/LazyVim", import = "lazyvim.plugins" },
    -- Our plugin specs: picks up all files in lua/plugins/
    -- (extras.lua enables the vscode extra; vscode.lua adds explicit disables)
    { import = "plugins" },
  },
  defaults = {
    lazy = false,    -- load plugins eagerly unless they opt in to lazy loading
    version = false, -- always use the latest git commit, not tagged releases
  },
  install = {
    colorscheme = { "tokyonight", "habamax" },
  },
  checker = {
    enabled = true,
    notify = false, -- suppress the "updates available" notification on startup
  },
  performance = {
    rtp = {
      -- Disable built-in plugins that LazyVim supersedes or that conflict
      disabled_plugins = {
        "gzip",
        "matchit",
        "matchparen",
        "netrwPlugin",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})
