-- Keymaps — non-leader bindings that apply everywhere.
--
-- VSCode-proxied leader bindings (vim.fn.VSCodeNotify calls) live in
-- lua/plugins/vscode.lua, not here, so they can be gated on vim.g.vscode.

-- jk to exit insert mode (not in LazyVim by default)
vim.keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode" })
