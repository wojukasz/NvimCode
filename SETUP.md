# Setup

## Prerequisites

- **Neovim 0.9+** — install via `sudo pacman -S neovim` (Arch/WSL); `brew install neovim` (macOS)
- **Git** — required by lazy.nvim for cloning plugins
- **AntiGravity** (or VS Code) with the
  [vscode-neovim](https://marketplace.visualstudio.com/items?itemName=asvetliakov.vscode-neovim)
  extension installed

> Do NOT install `vscodevim.vim` alongside `vscode-neovim` — they conflict.

## 1. Clone the repository

```bash
git clone https://github.com/wojukasz/NvimCode.git ~/git/NvimCode
```

## 2. Symlink the Neovim config

```bash
ln -sf ~/git/NvimCode/nvim ~/.config/nvim
```

AntiGravity stores config under `~/.config/Antigravity/User/`
(VS Code: `~/.config/Code/User/`).

## 3. Create a dedicated AntiGravity profile (recommended)

Using a separate profile keeps NvimCode isolated from your daily-use environment.

1. Open the command palette (`Ctrl+Shift+P`)
2. Run **Profiles: Create Profile…** — name it `nvimcode`
3. Switch to the new profile
4. Install the `vscode-neovim` extension in this profile (fresh profiles have no extensions)

## 4. Apply editor settings

From the command palette, run:
- **Preferences: Open Profile Settings (JSON)** — paste contents of `editor/antigravity/settings.json`
- **Preferences: Open Profile Keyboard Shortcuts (JSON)** — paste contents of `editor/antigravity/keybindings.json`

Replace `<user>` in `settings.json` with your Linux username.

## 5. First launch

Open a file in AntiGravity. On the first run, lazy.nvim will bootstrap itself and install all
plugins. This takes a minute. Subsequent launches are fast.

Run `:checkhealth lazy` inside Neovim to verify there are no critical errors.

## Verification checklist

- [ ] `nvim` starts without errors in the terminal
- [ ] `nvim` inside AntiGravity: status bar shows Neovim mode indicator
- [ ] `:Lazy` shows LazyVim and the VSCode extra loaded
- [ ] Leader key (`<Space>`) is responsive with no lag
- [ ] `gd`, `K`, `<leader>ca` proxy to VSCode IntelliSense actions
