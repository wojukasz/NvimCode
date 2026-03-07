-- vscode.lua — belt-and-suspenders plugin disables for the VSCode environment.
--
-- The LazyVim VSCode extra (imported in extras.lua) already handles many of
-- these. This file makes the disables explicit so they survive upstream changes.
--
-- cond = not vim.g.vscode  (boolean, evaluated at table construction time)
-- vscode-neovim sets vim.g.vscode = 1 before init.lua runs, so this is safe.

local not_vscode = not vim.g.vscode

return {
  -- UI — VSCode owns the interface; these plugins cause conflicts or visual noise
  { "nvim-lualine/lualine.nvim",   cond = not_vscode },
  { "akinsho/bufferline.nvim",     cond = not_vscode },
  { "folke/noice.nvim",            cond = not_vscode },
  { "nvimdev/dashboard-nvim",      cond = not_vscode },
  { "goolord/alpha-nvim",          cond = not_vscode },

  -- LSP / completion — VSCode IntelliSense takes over entirely
  { "neovim/nvim-lspconfig",                  cond = not_vscode },
  { "williamboman/mason.nvim",                cond = not_vscode },
  { "williamboman/mason-lspconfig.nvim",      cond = not_vscode },
  { "hrsh7th/nvim-cmp",                       cond = not_vscode },
  { "saghen/blink.cmp",                       cond = not_vscode },

  -- File trees — use VSCode's built-in explorer instead
  { "nvim-neo-tree/neo-tree.nvim", cond = not_vscode },
  { "nvim-tree/nvim-tree.lua",     cond = not_vscode },

  -- Fuzzy finders — use VSCode's command palette / file picker
  { "nvim-telescope/telescope.nvim", cond = not_vscode },
  { "ibhagwan/fzf-lua",              cond = not_vscode },

  -- Visual noise — causes rendering issues inside VSCode
  { "lukas-reineke/indent-blankline.nvim", cond = not_vscode },
}
