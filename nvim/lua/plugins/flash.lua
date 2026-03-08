-- flash.lua — ensure flash.nvim loads inside VSCode and document VSCode behaviour.
--
-- flash.nvim is part of LazyVim core (lazyvim.plugins.editor). The LazyVim
-- VSCode extra already marks it vscode = true, but we set it here explicitly
-- so NvimCode's intent is self-documenting (same belt-and-suspenders pattern
-- used by which-key.lua).
--
-- Key bindings (LazyVim defaults, unchanged):
--   s     — flash jump          (normal, visual, operator-pending)   ✓ both environments
--   S     — flash treesitter    (normal, visual)   → proxied to workbench.action.gotoSymbol in VSCode
--   r     — remote flash        (operator-pending)                   ✓ both environments
--   R     — treesitter search   (operator-pending, visual)           ⚠ broken in VSCode; see KNOWN_ISSUES.md
--   <C-s> — toggle flash in /? search mode                          ✓ both environments
--
-- Jump labels render as virtual text overlays — vscode-neovim forwards these
-- correctly so the picker UI works identically to standalone Neovim.

-- In VSCode, flash's `S` (treesitter jump) silently does nothing because treesitter
-- highlights are disabled by lazyvim.plugins.extras.vscode. Override `S` with VSCode's
-- Go to Symbol — semantically equivalent: jump to a named symbol in the current file.
-- `R` (operator-pending treesitter search) has no clean VSCode proxy and remains unmapped.
if vim.g.vscode then
  vim.keymap.set({ "n", "x" }, "S", function()
    vim.fn.VSCodeNotify("workbench.action.gotoSymbol")
  end, { desc = "Goto Symbol (VSCode)" })
end

return {
  {
    "folke/flash.nvim",
    vscode = true, -- load inside VSCode (belt-and-suspenders alongside lazyvim.plugins.extras.vscode)
  },
}
