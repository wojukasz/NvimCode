-- which-key.lua — enable which-key in VSCode and register leader prefix groups.
--
-- which-key.nvim is part of LazyVim core (lazyvim.plugins.editor) and loads
-- in standalone Neovim automatically. However, the LazyVim VSCode extra only
-- loads plugins in its hardcoded enabled list OR those with `vscode = true`.
-- Setting that flag here ensures which-key loads inside AntiGravity/VS Code.
--
-- LazyVim core already registers most leader groups (<leader>f/s/c/b/g/w/x/u).
-- We re-declare them here so NvimCode is self-documenting (per CLAUDE.md) and
-- add <leader>t (terminal), which LazyVim has no opinion on by default.
--
-- No vim.g.vscode conditionals needed — same groups apply in both environments.
-- which-key floating windows render correctly in vscode-neovim.
--
-- LazyVim declares opts_extend = { "spec" } on which-key, so lazy.nvim
-- deep-merges all opts.spec tables from every plugin file. Using opts.spec
-- here follows that pattern; no config() function required.

return {
  {
    "folke/which-key.nvim",
    vscode = true, -- allow loading inside VSCode (not in LazyVim VSCode extra's built-in list)
    opts = {
      spec = {
        -- ── Leader prefix groups ────────────────────────────────────────────
        -- LazyVim core registers all of these already. Re-declared here so
        -- NvimCode's prefix convention is explicit and survives upstream changes.
        { "<leader>f", group = "file/find" },
        { "<leader>s", group = "search" },
        { "<leader>c", group = "code" },
        { "<leader>b", group = "buffer" },
        { "<leader>g", group = "git" },
        { "<leader>w", group = "windows" },
        { "<leader>x", group = "diagnostics/quickfix" },
        { "<leader>u", group = "ui" },

        -- <leader>t is not registered by LazyVim core (no built-in terminal
        -- plugin by default). Added here per CLAUDE.md keybinding conventions.
        { "<leader>t", group = "terminal" },
      },
    },
  },
}
