# Changelog

All notable changes to NvimCode are documented here.
Format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

---

## [Unreleased]

### Added
- Initial scaffold: vanilla LazyVim bootstrap with VSCode extra enabled
- `nvim/init.lua` — minimal entry point delegating to `config.lazy`
- `nvim/lua/config/lazy.lua` — lazy.nvim bootstrap + LazyVim setup
- `nvim/lua/config/options.lua` — minimal option overrides (scrolloff = 8)
- `nvim/lua/config/keymaps.lua` — `jk` insert-mode escape
- `nvim/lua/plugins/extras.lua` — VSCode extra import
- `nvim/lua/plugins/vscode.lua` — explicit plugin disables for VSCode environment
- `editor/antigravity/settings.json` — vscode-neovim settings (replaces VimCode-era VSCodeVim config)
- `editor/antigravity/keybindings.json` — minimal VSCode-side bindings (split nav, terminal toggle)
