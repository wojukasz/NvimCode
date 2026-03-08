-- mini.lua — ensure mini.ai loads inside VSCode and document text object coverage.
--
-- mini.ai is part of LazyVim core (lazyvim.plugins.coding). The LazyVim
-- VSCode extra already marks it vscode = true, but we set it here explicitly
-- so NvimCode's intent is self-documenting (same belt-and-suspenders pattern
-- used by which-key.lua and flash.lua).
--
-- ── Text objects available in VSCode (delimiter-based, always work) ─────────
--   a( i(   around/inside parentheses
--   a[ i[   around/inside brackets
--   a{ i{   around/inside braces
--   a" i"   around/inside double quotes
--   a' i'   around/inside single quotes
--   a` i`   around/inside backticks
--   a< i<   around/inside angle brackets
--   g[  g]  jump to start / end of text object
--
-- ── Text objects NOT available in VSCode (require treesitter) ───────────────
--   af if   around/inside function   ⚠ see KNOWN_ISSUES.md
--   ac ic   around/inside class      ⚠ see KNOWN_ISSUES.md
--
-- Treesitter highlights are disabled in VSCode by lazyvim.plugins.extras.vscode.
-- The treesitter text objects silently return nothing rather than erroring.

return {
  {
    "echasnovski/mini.ai",
    vscode = true, -- load inside VSCode (belt-and-suspenders alongside lazyvim.plugins.extras.vscode)
  },
}
