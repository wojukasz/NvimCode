-- Enabled LazyVim extras.
--
-- Session 1: VSCode extra (plugin disables / vscode = true for core plugins).
-- Session 2: flash.nvim + mini.ai explicitly opted in via lua/plugins/flash.lua
--            and lua/plugins/mini.lua (both are LazyVim core, not extras — their
--            individual files set vscode = true as belt-and-suspenders).
--
-- Add future extras here as { import = "lazyvim.plugins.extras.<category>.<name>" }.

return {
  { import = "lazyvim.plugins.extras.vscode" },
}
