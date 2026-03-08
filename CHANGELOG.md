# Changelog

All notable changes to NvimCode are documented here.
Format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

---

## [Unreleased]

---

## [0.1.0] - 2026-03-08

First functional release of NvimCode. Establishes the core LazyVim + vscode-neovim
architecture: one Neovim config that runs identically in standalone WSL and inside
AntiGravity/VS Code.

### Added — Neovim config

- `nvim/init.lua` — minimal entry point delegating to `config.lazy`
- `nvim/lua/config/lazy.lua` — lazy.nvim bootstrap + LazyVim setup; leader key set to `<Space>`
- `nvim/lua/config/options.lua` — `scrolloff = 8` (LazyVim default is 4)
- `nvim/lua/config/keymaps.lua` — `jk` insert-mode escape
- `nvim/lua/plugins/extras.lua` — imports `lazyvim.plugins.extras.vscode`
- `nvim/lua/plugins/vscode.lua` — `cond = not vim.g.vscode` disables for 13 plugins that
  conflict with or are redundant in the VSCode host: lualine, bufferline, noice, dashboard,
  alpha (UI); nvim-lspconfig, mason, mason-lspconfig, nvim-cmp, blink.cmp (LSP/completion);
  neo-tree, nvim-tree (file trees); telescope, fzf-lua (fuzzy finders); indent-blankline (visual)
- `nvim/lua/plugins/which-key.lua` — which-key enabled in VSCode via `vscode = true`; all 9
  `<leader>` prefix groups registered with labels: `f` (file), `s` (search), `c` (code),
  `b` (buffer), `g` (git), `w` (window), `x` (diagnostics), `u` (ui), `t` (terminal)
- `nvim/lua/plugins/flash.lua` — flash.nvim enabled in VSCode via `vscode = true`; `s`
  (label jump), `r` (remote), and `<C-s>` (toggle in command mode) work in both environments;
  `S` overridden in VSCode (see Fixed)
- `nvim/lua/plugins/mini.lua` — mini.ai enabled in VSCode via `vscode = true`; all
  delimiter-based text objects (`va)`, `ci"`, `da]`, etc.) work in both environments
- `nvim/lua/plugins/lsp.lua` — VSCode proxy keymaps (only active when `vim.g.vscode`):
  - Navigation: `gd` (definition), `gr` (references), `gI` (implementation), `gy` (type
    definition), `gD` (declaration) — routed via `VSCodeNotify`
  - Info: `K` (hover), `gK` (signature help), `<C-k>` (signature help insert mode)
  - Code actions: `<leader>ca` (quick fix), `<leader>cA` (source action), `<leader>cr` (rename)
  - Reference navigation: `]]` / `[[` (next/prev reference)

### Added — VSCode / AntiGravity layer

- `editor/antigravity/settings.json` — vscode-neovim bridge configuration:
  - Neovim binary path (`/usr/bin/nvim`) and init path
  - Process affinity (`extensions.experimental.affinity`) for reduced input lag
  - `editor.lineNumbers: "relative"`
  - List keyboard navigation fix (`workbench.list.keyboardNavigation: "simple"`)
- `editor/antigravity/keybindings.json` — VSCode-side bindings filling gaps Neovim cannot reach:
  - Split focus: `Ctrl+h/j/k/l` with `editorTextFocus && neovim.mode != insert` `when` clause
  - Terminal toggle: `Ctrl+;` bidirectional (focus terminal / focus editor)
  - Suggestion widget navigation: `Ctrl+j/k` to move through IntelliSense items
  - Quick Open navigation: `Ctrl+j/k` in the file picker
  - List navigation: `j/k` in list/tree views
  - Explorer collapse/expand: `h/l`

### Added — Documentation

- `README.md` — project goal, feature list (LazyVim, vscode-neovim, which-key, flash.nvim,
  mini.ai, LSP proxies), quick install (3 steps), links to SETUP.md and KEYBINDINGS.md
- `SETUP.md` — full step-by-step guide: fresh AntiGravity profile creation (Step 1),
  vscode-neovim extension install, repo clone, symlink to `~/.config/nvim`, applying
  settings/keybindings via "Open Profile Settings (JSON)", first launch verification;
  WSL Arch Linux primary, macOS paths in parentheses; uninstall instructions
- `KEYBINDINGS.md` — complete binding reference grouped by prefix category; dual-column
  Standalone/VSCode tables; flash.nvim motion section; mini.ai text object section with
  treesitter limitations noted; VSCode-side `keybindings.json` tables
- `KNOWN_ISSUES.md` — two documented limitations with workarounds (see Known Limitations)

### Fixed

- `flash.nvim` `S` (treesitter jump) silently no-ops in VSCode because treesitter highlights
  are disabled. Fixed by overriding `S` in VSCode to call `workbench.action.gotoSymbol` via
  `VSCodeNotify` — semantically equivalent (jump to a named symbol in the current file).
  Standalone Neovim behaviour is unchanged.

### Known Limitations

- `flash.nvim` `R` (treesitter search, operator-pending) does nothing in VSCode — no clean
  proxy exists for operator-pending treesitter search; use `s` (label jump) instead
- `mini.ai` `af`/`if` (function) and `ac`/`ic` (class) text objects unavailable in VSCode —
  treesitter highlights are disabled; use `Shift+Alt+→` (Expand Selection) for syntax-scope
  selection

---

[0.1.0]: https://github.com/wojukasz/NvimCode/releases/tag/v0.1.0
