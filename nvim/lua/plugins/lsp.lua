-- lsp.lua — VSCode proxy keymaps for LSP actions.
--
-- In standalone Neovim: LazyVim's nvim-lspconfig registers all LSP keymaps via
-- LspAttach (lazyvim/plugins/lsp/init.lua). Nothing in this file runs there.
--
-- In VSCode: nvim-lspconfig is disabled via `cond = not_vscode` in vscode.lua,
-- so LazyVim's LspAttach keymaps are never registered. This file supplies
-- equivalent proxy keymaps via VSCodeNotify.
--
-- All commands use VSCodeNotify (fire-and-forget, async). VSCodeCall is not
-- needed here — none of these actions require a return value or must block
-- before continuing. VSCodeCall would be appropriate if, for example, a rename
-- needed to complete before a subsequent buffer read; that is not the case here.
--
-- Keys match LazyVim's defaults exactly (lazyvim/plugins/lsp/init.lua lines 79-101).
-- Only keymaps with a direct VSCode equivalent are included; see footer for omissions.

if not vim.g.vscode then
  return {}
end

local notify = vim.fn.VSCodeNotify

-- ── Navigation ────────────────────────────────────────────────────────────────
vim.keymap.set("n", "gd", function() notify("editor.action.revealDefinition")     end, { desc = "Goto Definition" })
vim.keymap.set("n", "gr", function() notify("editor.action.goToReferences")       end, { desc = "References" })
vim.keymap.set("n", "gI", function() notify("editor.action.goToImplementation")   end, { desc = "Goto Implementation" })
vim.keymap.set("n", "gy", function() notify("editor.action.goToTypeDefinition")   end, { desc = "Goto T[y]pe Definition" })
vim.keymap.set("n", "gD", function() notify("editor.action.revealDeclaration")    end, { desc = "Goto Declaration" })

-- ── Info ──────────────────────────────────────────────────────────────────────
vim.keymap.set("n", "K",    function() notify("editor.action.showHover")              end, { desc = "Hover" })
vim.keymap.set("n", "gK",   function() notify("editor.action.triggerParameterHints") end, { desc = "Signature Help" })
vim.keymap.set("i", "<C-k>", function() notify("editor.action.triggerParameterHints") end, { desc = "Signature Help" })

-- ── Code actions (leader) ─────────────────────────────────────────────────────
vim.keymap.set({ "n", "x" }, "<leader>ca", function() notify("editor.action.quickFix")    end, { desc = "Code Action" })
vim.keymap.set({ "n", "x" }, "<leader>cA", function() notify("editor.action.sourceAction") end, { desc = "Source Action" })
vim.keymap.set("n",           "<leader>cr", function() notify("editor.action.rename")       end, { desc = "Rename" })

-- ── Reference navigation ──────────────────────────────────────────────────────
-- LazyVim uses Snacks.words for these (requires documentHighlight capability).
-- VSCode equivalent: word-highlight next/prev.
vim.keymap.set("n", "]]", function() notify("editor.action.wordHighlight.next") end, { desc = "Next Reference" })
vim.keymap.set("n", "[[", function() notify("editor.action.wordHighlight.prev") end, { desc = "Prev Reference" })

-- Omitted (no direct VSCode equivalent):
--   <leader>cl  — LSP Info         (Snacks.picker.lsp_config — no VSCode counterpart)
--   <leader>cc  — Run Codelens     (CodeLens in VSCode is click-driven, no standard command)
--   <leader>cC  — Refresh Codelens (same reason)
--   <leader>cR  — Rename File      (requires fileutils extension, not universally available)
--   <a-n>/<a-p> — Alt ref nav      (functionally duplicates ]]/[[; omit to avoid Alt conflicts)

return {}
