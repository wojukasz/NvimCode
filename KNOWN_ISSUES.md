# Known Issues

Format: `## Issue title` → description → workaround → status.

---

## flash.nvim: `S` proxied to VSCode Go to Symbol

**Description:** flash's `S` (treesitter jump) silently no-ops in AntiGravity because
`lazyvim.plugins.extras.vscode` disables the treesitter highlight module to avoid
rendering conflicts with VSCode's own syntax highlighting.

**Fix:** `S` is overridden in VSCode (in `nvim/lua/plugins/flash.lua`) to call
`workbench.action.gotoSymbol` — VSCode's built-in Go to Symbol picker. The semantic
intent is the same: jump to a named symbol in the current file. In standalone Neovim,
`S` retains its original flash treesitter behaviour unchanged.

Not affected in either environment: `s` (label jump), `r` (remote flash), `<C-s>`.

**Status:** Fixed — `S` now proxies to `workbench.action.gotoSymbol` in VSCode.

---

## flash.nvim: `R` (treesitter search) does nothing in AntiGravity/VSCode

**Description:** `R` (treesitter search in operator-pending/visual mode) silently no-ops
in AntiGravity for the same reason as `S` above — treesitter highlights are disabled.

`R` is an operator-pending motion: it is used as part of a compound command such as
`cR` (change around treesitter node). There is no clean VSCode-side proxy for an
operator-pending motion; VSCode has no concept of "select this operator's target from a
treesitter query".

**Workaround:** Use `s` for label-based jumping (operator-pending works: `cs`, `ds`).
For function/class scope selection, use `Shift+Alt+→` (Expand Selection) to grow the
selection by syntax scope.

**Status:** Won't fix — no VSCode equivalent for operator-pending treesitter search.

---

## mini.ai: treesitter text objects (`af`/`if`, `ac`/`ic`) unavailable in AntiGravity/VSCode

**Description:** The `af`/`if` (around/inside function) and `ac`/`ic`
(around/inside class) text objects do nothing in AntiGravity. Like the flash
issue above, these depend on treesitter queries that are disabled by the VSCode
extra.

All delimiter-based text objects work correctly in VSCode:
`a(`/`i(`, `a[`/`i[`, `a{`/`i{`, `a"`/`i"`, `a'`/`i'`, `` a` ``/`` i` ``,
`a<`/`i<`, and `g[`/`g]` (jump to text object boundaries).

**Workaround:** Use VSCode's native selection commands for function/class scope:
- `Shift+Alt+→` (Expand Selection) grows selection by syntax scope
- `Ctrl+Shift+O` (Go to Symbol) then select the function header

**Status:** Won't fix — same structural reason as the flash treesitter issue.
Document clearly so users know which text objects to rely on inside VSCode.

---

<!--
Template:

## Issue title

**Description:** What goes wrong and when.

**Workaround:** Steps to work around the issue.

**Status:** Open / Fixed in X / Won't fix
-->
