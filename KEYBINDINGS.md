# Keybindings

Leader key: `<Space>` (set in `nvim/lua/config/lazy.lua`).

All Neovim-side bindings follow [LazyVim conventions](https://www.lazyvim.org/keymaps).
VSCode-side bindings (requiring `when` clauses) are in `editor/antigravity/keybindings.json`.

Column key: ✓ works in both | ⚠ broken in VSCode (see KNOWN_ISSUES.md) | — not available

---

## Insert mode

| Key | Action | Notes |
|-----|--------|-------|
| `jk` | Exit insert mode | NvimCode addition — not in LazyVim by default |
| `<C-k>` | Signature help | VSCode: `editor.action.triggerParameterHints` |

---

## Normal mode — motion (flash.nvim)

| Key | Mode | Action | VSCode |
|-----|------|--------|--------|
| `s` | n/v/o | Flash jump — label picker | ✓ |
| `S` | n/v | Flash treesitter jump / Goto Symbol | ✓ proxied to `workbench.action.gotoSymbol` |
| `r` | o | Remote flash | ✓ |
| `R` | o/v | Treesitter search | ⚠ broken |
| `<C-s>` | n | Toggle flash in `/` search mode | ✓ |

---

## Normal mode — LSP / navigation

Standalone Neovim: set by LazyVim's `LspAttach` via `nvim-lspconfig`.
AntiGravity/VSCode: proxy keymaps defined in `nvim/lua/plugins/lsp.lua` via `VSCodeNotify`.

| Key | Mode | Action | Standalone Neovim | AntiGravity/VSCode |
|-----|------|--------|-------------------|--------------------|
| `gd` | n | Goto Definition | `vim.lsp.buf.definition` | `editor.action.revealDefinition` |
| `gr` | n | References | `vim.lsp.buf.references` | `editor.action.goToReferences` |
| `gI` | n | Goto Implementation | `vim.lsp.buf.implementation` | `editor.action.goToImplementation` |
| `gy` | n | Goto T[y]pe Definition | `vim.lsp.buf.type_definition` | `editor.action.goToTypeDefinition` |
| `gD` | n | Goto Declaration | `vim.lsp.buf.declaration` | `editor.action.revealDeclaration` |
| `K` | n | Hover | `vim.lsp.buf.hover()` | `editor.action.showHover` |
| `gK` | n | Signature Help | `vim.lsp.buf.signature_help()` | `editor.action.triggerParameterHints` |
| `]]` | n | Next Reference | `Snacks.words.jump(1)` | `editor.action.wordHighlight.next` |
| `[[` | n | Prev Reference | `Snacks.words.jump(-1)` | `editor.action.wordHighlight.prev` |

---

## Text objects (mini.ai)

Use with any operator: `d`, `c`, `y`, `v`, etc. `a` = around (includes delimiters), `i` = inside.

### Delimiter-based — ✓ both environments

| Object | Around | Inside |
|--------|--------|--------|
| Parentheses | `a(` or `a)` | `i(` or `i)` |
| Brackets | `a[` | `i[` |
| Braces | `a{` | `i{` |
| Double quotes | `a"` | `i"` |
| Single quotes | `a'` | `i'` |
| Backticks | `` a` `` | `` i` `` |
| Angle brackets | `a<` | `i<` |

### Boundary jumps — ✓ both environments

| Key | Action |
|-----|--------|
| `g[` | Jump to start of text object |
| `g]` | Jump to end of text object |

### Treesitter-based — ⚠ broken in AntiGravity/VSCode

Treesitter highlights are disabled in VSCode by `lazyvim.plugins.extras.vscode`.
These text objects silently return nothing rather than erroring.

| Object | Around | Inside |
|--------|--------|--------|
| Function | `af` | `if` |
| Class | `ac` | `ic` |

See [KNOWN_ISSUES.md](KNOWN_ISSUES.md) for workarounds.

---

## Normal mode — leader prefixes

### `<leader>f` — File / find

| Key | Action | Standalone | VSCode |
|-----|--------|------------|--------|
| `<leader><space>` | Find files | snacks picker | `editor.action.quickOpen` |
| `<leader>ff` | Find files | snacks picker | — (use `<leader><space>`) |
| `<leader>fr` | Recent files | snacks picker | — |
| `<leader>fb` | Browse buffers | snacks picker | — |
| `<leader>fn` | New file | LazyVim default | ✓ |
| `<leader>fg` | Find git files | snacks picker | — |
| `<leader>ft` | Toggle terminal (root dir) | LazyVim default | `workbench.action.terminal.toggleTerminal` |
| `<leader>fT` | Toggle terminal (cwd) | LazyVim default | `workbench.action.terminal.toggleTerminal` |

---

### `<leader>s` — Search

| Key | Action | Standalone | VSCode |
|-----|--------|------------|--------|
| `<leader>/` | Grep (cwd) | snacks live grep | `workbench.action.findInFiles` |
| `<leader>sg` | Grep | snacks live grep | — |
| `<leader>ss` | Goto symbol (buffer) | snacks picker | `workbench.action.gotoSymbol` |
| `<leader>sS` | Goto symbol (workspace) | snacks picker | — |
| `<leader>sw` | Search word under cursor | snacks grep | — |

---

### `<leader>c` — Code (LSP)

| Key | Action | Standalone Neovim | AntiGravity/VSCode |
|-----|--------|-------------------|--------------------|
| `<leader>ca` | Code Action | `vim.lsp.buf.code_action` | `editor.action.quickFix` |
| `<leader>cA` | Source Action | `LazyVim.lsp.action.source` | `editor.action.sourceAction` |
| `<leader>cr` | Rename symbol | `vim.lsp.buf.rename` | `editor.action.rename` |
| `<leader>cl` | LSP Info | `Snacks.picker.lsp_config()` | — |
| `<leader>cc` | Run Codelens | `vim.lsp.codelens.run` | — |
| `<leader>cC` | Refresh Codelens | `vim.lsp.codelens.refresh` | — |
| `<leader>cR` | Rename File | `Snacks.rename.rename_file()` | — |

---

### `<leader>b` — Buffer

| Key | Action | Standalone | VSCode |
|-----|--------|------------|--------|
| `<leader>bb` | Switch to other buffer | LazyVim default | ✓ |
| `<leader>bd` | Delete buffer | LazyVim default | ✓ |
| `<leader>bD` | Delete other buffers | LazyVim default | ✓ |
| `<S-h>` | Previous buffer / tab | prev buffer | prev editor tab |
| `<S-l>` | Next buffer / tab | next buffer | next editor tab |

---

### `<leader>g` — Git

Git keymaps use snacks.nvim. Most require lazygit or git tooling that is not available in VSCode.

| Key | Action | Standalone | VSCode |
|-----|--------|------------|--------|
| `<leader>gg` | Lazygit (root dir) | snacks lazygit | — |
| `<leader>gG` | Lazygit (cwd) | snacks lazygit | — |
| `<leader>gb` | Git blame line | snacks git | — |
| `<leader>gf` | File history | snacks git | — |
| `<leader>gl` | Git log | snacks git | — |
| `<leader>gc` | Git commits | snacks git | — |
| `<leader>gs` | Git status | snacks git | — |

---

### `<leader>w` — Windows

vscode-neovim forwards `<C-w>` commands to Neovim, so most window operations work in
both environments. `<C-h/j/k/l>` for split focus is handled VSCode-side via keybindings.json.

| Key | Action | Standalone | VSCode |
|-----|--------|------------|--------|
| `<leader>ww` | Other window | `<C-w>w` | ✓ via vscode-neovim |
| `<leader>wd` | Delete window | `<C-w>c` | ✓ via vscode-neovim |
| `<leader>wv` | Split vertical | `<C-w>v` | ✓ via vscode-neovim |
| `<leader>ws` | Split horizontal | `<C-w>s` | ✓ via vscode-neovim |
| `<leader>w-` | Split below | `<C-w>s` | ✓ via vscode-neovim |
| `<leader>w\|` | Split right | `<C-w>v` | ✓ via vscode-neovim |
| `<C-h>` | Focus left split | vscode-neovim | keybindings.json |
| `<C-j>` | Focus below split | vscode-neovim | keybindings.json |
| `<C-k>` | Focus above split | vscode-neovim | keybindings.json |
| `<C-l>` | Focus right split | vscode-neovim | keybindings.json |

---

### `<leader>x` — Diagnostics / quickfix

Diagnostic list keymaps use trouble.nvim or snacks.nvim which are disabled in VSCode.
`]d` / `[d` (native `vim.diagnostic`) may work depending on vscode-neovim version.

| Key | Action | Standalone | VSCode |
|-----|--------|------------|--------|
| `<leader>xx` | Diagnostics list | trouble/snacks | — |
| `<leader>xX` | Buffer diagnostics | trouble/snacks | — |
| `<leader>xq` | Quickfix list | trouble/snacks | — |
| `<leader>xl` | Location list | trouble/snacks | — |
| `]d` | Next diagnostic | `vim.diagnostic.goto_next` | partial |
| `[d` | Prev diagnostic | `vim.diagnostic.goto_prev` | partial |

---

### `<leader>u` — UI toggles

| Key | Action | Standalone | VSCode |
|-----|--------|------------|--------|
| `<leader>ud` | Toggle diagnostics | LazyVim default | partial |
| `<leader>uf` | Toggle format on save | LazyVim default | ✓ |
| `<leader>ul` | Toggle line numbers | LazyVim default | ✓ |
| `<leader>uw` | Toggle word wrap | LazyVim default | ✓ |
| `<leader>ur` | Toggle relative numbers | LazyVim default | ✓ |
| `<leader>us` | Toggle spelling | LazyVim default | ✓ |
| `<leader>un` | Dismiss notifications | snacks.nvim | — |

---

### `<leader>t` — Terminal

The `<leader>t` group is registered in which-key. No Neovim-side terminal keymaps are
defined yet — terminal access goes through `<leader>ft` / `<C-;>` (VSCode-side).

| Key | Action | Standalone | VSCode |
|-----|--------|------------|--------|
| `<leader>ft` | Toggle terminal | LazyVim default | `workbench.action.terminal.toggleTerminal` |
| `<C-/>` | Toggle terminal | LazyVim default | `workbench.action.terminal.toggleTerminal` |

---

## VSCode-side bindings (keybindings.json)

These bindings live in `editor/antigravity/keybindings.json` and require VSCode-side
`when` clauses. They cover UI elements where vscode-neovim is not active.

### Split / editor group navigation

| Key | Action | When |
|-----|--------|------|
| `Ctrl+h` | Focus left editor group | `editorTextFocus && !terminalFocus` |
| `Ctrl+j` | Focus below editor group | `editorTextFocus && !terminalFocus && !suggestWidgetVisible && !inQuickOpen` |
| `Ctrl+k` | Focus above editor group | `editorTextFocus && !terminalFocus && !suggestWidgetVisible && !inQuickOpen` |
| `Ctrl+l` | Focus right editor group | `editorTextFocus && !terminalFocus` |

### Terminal toggle

| Key | Action | When |
|-----|--------|------|
| `Ctrl+;` | Focus terminal | `!terminalFocus` |
| `Ctrl+;` | Focus active editor | `terminalFocus` |

### Suggestion widget and Quick Open

| Key | Action | When |
|-----|--------|------|
| `Ctrl+j` | Select next suggestion | `suggestWidgetVisible` |
| `Ctrl+k` | Select prev suggestion | `suggestWidgetVisible` |
| `Ctrl+j` | Quick Open: select next | `inQuickOpen` |
| `Ctrl+k` | Quick Open: select prev | `inQuickOpen` |

### List / explorer navigation

| Key | Action | When |
|-----|--------|------|
| `j` | Focus down in list | `listFocus && !inputFocus` |
| `k` | Focus up in list | `listFocus && !inputFocus` |
| `h` | Collapse folder | `filesExplorerFocus && !inputFocus` |
| `l` | Expand folder / open file | `filesExplorerFocus && !inputFocus` |
