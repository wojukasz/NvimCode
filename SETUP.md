# Setup

> **Platform:** WSL2 Arch Linux. macOS paths shown in parentheses where they differ.

---

## Prerequisites

| Requirement | Arch/WSL install | macOS install | Verify |
|---|---|---|---|
| Neovim 0.9+ | `sudo pacman -S neovim` | `brew install neovim` | `nvim --version` |
| Git | `sudo pacman -S git` | `brew install git` | `git --version` |
| AntiGravity or VS Code | — | — | launch and confirm it opens |

> **Do NOT install `vscodevim.vim`** alongside `vscode-neovim` — they conflict and will
> break each other. If you have VSCodeVim installed in your main profile, use a separate
> NvimCode profile (Step 1) to avoid the conflict.

---

## Step 1 — Create a fresh AntiGravity profile

Using a dedicated profile keeps NvimCode completely isolated from your daily-use
environment. This prevents extension conflicts and lets you iterate safely.

1. Open the command palette: `Ctrl+Shift+P`
2. Run **Profiles: Create Profile…**
3. Name it `nvimcode` (or any name you prefer)
4. **Switch to the new profile immediately** before continuing

> Fresh profiles start with zero extensions — nothing from your main profile carries over.
> This is intentional: only the extensions needed for NvimCode are installed here.

---

## Step 2 — Install vscode-neovim in the new profile

With the `nvimcode` profile active:

1. Open the Extensions panel (`Ctrl+Shift+X`)
2. Search for `asvetliakov.vscode-neovim`
3. Install it

Optional but recommended:
- `eamodio.gitlens` — git integration

Do **not** install `vscodevim.vim` (`vscodevim`) in this profile.

---

## Step 3 — Clone the repository

```bash
git clone https://github.com/wojukasz/NvimCode.git ~/git/NvimCode
```

---

## Step 4 — Symlink the Neovim config

```bash
ln -sf ~/git/NvimCode/nvim ~/.config/nvim
```

This works on both Arch/WSL and macOS — `~/.config/nvim` is the XDG standard path
that Neovim uses on both platforms.

If you already have an existing Neovim config, back it up first:

```bash
mv ~/.config/nvim ~/.config/nvim.bak
```

---

## Step 5 — Apply editor settings

With the `nvimcode` profile active in AntiGravity:

1. Open the command palette: `Ctrl+Shift+P`
2. Run **Preferences: Open Profile Settings (JSON)**
   _(Use "Profile Settings", not "User Settings" — keeps the config scoped to this profile)_
3. Replace the contents with `editor/antigravity/settings.json` from this repo
4. **Replace `<user>` with your Linux username** in this line:
   ```json
   "vscode-neovim.neovimInitVimPaths.linux": "/home/<user>/.config/nvim/init.lua"
   ```

**macOS addition:** append these keys alongside the `.linux` entries:

```json
"vscode-neovim.neovimExecutablePaths.darwin": "/opt/homebrew/bin/nvim",
"vscode-neovim.neovimInitVimPaths.darwin": "/Users/<user>/.config/nvim/init.lua"
```

> Intel Mac: use `/usr/local/bin/nvim` instead of `/opt/homebrew/bin/nvim`.

---

## Step 6 — Apply keybindings

With the `nvimcode` profile active:

1. Open the command palette: `Ctrl+Shift+P`
2. Run **Preferences: Open Profile Keyboard Shortcuts (JSON)**
3. Replace the contents with `editor/antigravity/keybindings.json` from this repo

These bindings add split navigation (`Ctrl+h/j/k/l`), terminal toggle (`Ctrl+;`),
suggestion widget navigation, and Vim-style list/explorer navigation. See
[KEYBINDINGS.md](KEYBINDINGS.md) for the full table.

---

## Step 7 — First launch

Open any file in AntiGravity with the `nvimcode` profile active.

On the very first run, **lazy.nvim bootstraps itself** — it clones the plugin manager and
then downloads and installs all plugins. This takes about a minute. A progress indicator
appears in the Neovim buffer. Subsequent launches are fast (plugins cached in
`~/.local/share/nvim/lazy/`).

Inside the Neovim buffer, run these checks:

```vim
:checkhealth lazy     " verify lazy.nvim has no critical errors
:Lazy                 " open plugin manager UI — confirm LazyVim and VSCode extra are loaded
```

---

## Verification checklist

- [ ] `nvim` launches without errors in the WSL terminal
- [ ] `nvim` inside AntiGravity: the status bar shows the Neovim mode indicator (`NORMAL`, `INSERT`, etc.)
- [ ] `<Space>` in normal mode inside AntiGravity opens the which-key popup
- [ ] `s` triggers flash.nvim jump labels (letter overlays appear on visible words)
- [ ] `gd` on a symbol → jumps to definition (routed to VSCode IntelliSense)
- [ ] `K` on a symbol → shows hover documentation popup
- [ ] `<leader>ca` (i.e. `Space c a`) → opens the VS Code quick-fix / code actions menu
- [ ] `Ctrl+h/j/k/l` moves focus between editor splits
- [ ] `Ctrl+;` toggles terminal focus

---

## Uninstall / reset

Remove the symlink and optionally the plugin cache:

```bash
rm ~/.config/nvim                  # remove the symlink (does not delete the repo)
rm -rf ~/.local/share/nvim         # remove downloaded plugins (only if fully resetting)
rm -rf ~/.local/state/nvim         # remove Neovim state (swap, undo history, shada)
```

To delete the AntiGravity profile: command palette → **Profiles: Delete Profile…** →
select `nvimcode`. This removes the profile settings and keybindings but does not touch
the Neovim config or the cloned repository.
