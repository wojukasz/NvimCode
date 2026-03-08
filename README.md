# NvimCode

A LazyVim-based Neovim configuration designed to run inside **AntiGravity** and VS Code via the
[vscode-neovim](https://github.com/vscode-neovim/vscode-neovim) extension — and identically in a
standalone terminal.

**Neovim owns all editing behaviour. The host editor owns the UI.** Same leader keys, same muscle
memory, same which-key popups — whether you're in a WSL terminal or inside AntiGravity.

---

## What it does

- **LazyVim base** — the full LazyVim distro with its default keymaps and plugin ecosystem.
  All LazyVim conventions carry over; this config adds VSCode compatibility on top.

- **vscode-neovim bridge** — Neovim runs as a true embedded process inside AntiGravity/VS Code.
  Neovim handles all text editing (motions, operators, macros, registers); the host handles
  LSP, completion, file trees, and UI panels.

- **which-key discoverability** — pressing `<Space>` in normal mode shows all registered
  leader bindings with descriptions. Works identically in both environments.

- **flash.nvim jump motions** — `s` for label-based jumps, `r` for remote-flash
  (operator-pending). Both work in AntiGravity and standalone Neovim.

- **mini.ai enhanced text objects** — `va)`, `ci"`, `ca{`, `da[` and all delimiter-based
  text objects. Available in both environments.

- **LSP proxy keymaps** — `gd`, `gr`, `K`, `<leader>ca`, `<leader>cr` and more are defined
  for both environments: native `vim.lsp.buf.*` in standalone Neovim, `VSCodeNotify` to
  IntelliSense commands in AntiGravity.

---

## Quick install

> Full guide with profile setup: [SETUP.md](SETUP.md)

**Prerequisites:** Neovim 0.9+, Git, AntiGravity or VS Code with
`asvetliakov.vscode-neovim` installed in a fresh profile.

```bash
# 1. Clone
git clone https://github.com/wojukasz/NvimCode.git ~/git/NvimCode

# 2. Symlink
ln -sf ~/git/NvimCode/nvim ~/.config/nvim

# 3. Open AntiGravity — lazy.nvim bootstraps on first run (~1 min)
```

Then apply `editor/antigravity/settings.json` and `editor/antigravity/keybindings.json`
via the AntiGravity command palette. See [SETUP.md](SETUP.md) for the required profile step
and the `<user>` substitution in `settings.json`.

---

## Quick links

- [SETUP.md](SETUP.md) — prerequisites, profile creation, and step-by-step install
- [KEYBINDINGS.md](KEYBINDINGS.md) — all keybindings grouped by prefix
- [KNOWN_ISSUES.md](KNOWN_ISSUES.md) — known VSCode-specific limitations and workarounds
- [CHANGELOG.md](CHANGELOG.md) — version history

---

## Predecessor

NvimCode is the successor to [VimCode](https://github.com/wojukasz/VimCode), which used the
VSCodeVim extension. NvimCode is **not** a migration of VimCode — it is a clean rewrite built
around LazyVim and vscode-neovim. The keybinding conventions and plugin choices follow LazyVim
defaults, not VimCode patterns.
