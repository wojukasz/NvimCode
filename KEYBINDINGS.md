# Keybindings

Leader key: `<Space>` (set in `nvim/lua/config/lazy.lua`).

All Neovim-side bindings follow [LazyVim conventions](https://www.lazyvim.org/keymaps).
VSCode-side bindings (requiring `when` clauses) are in `editor/antigravity/keybindings.json`.

---

## Insert mode

| Key | Action |
|-----|--------|
| `jk` | Exit insert mode |

---

## Normal mode — leader prefixes

### `<leader>f` — File

| Key | Action |
|-----|--------|
| _to be added_ | |

### `<leader>s` — Search

| Key | Action |
|-----|--------|
| _to be added_ | |

### `<leader>c` — Code (LSP)

| Key | Action |
|-----|--------|
| _to be added_ | |

### `<leader>b` — Buffer

| Key | Action |
|-----|--------|
| _to be added_ | |

### `<leader>g` — Git

| Key | Action |
|-----|--------|
| _to be added_ | |

### `<leader>w` — Window

| Key | Action |
|-----|--------|
| _to be added_ | |

### `<leader>x` — Diagnostics

| Key | Action |
|-----|--------|
| _to be added_ | |

### `<leader>u` — UI toggles

| Key | Action |
|-----|--------|
| _to be added_ | |

### `<leader>t` — Terminal

| Key | Action |
|-----|--------|
| _to be added_ | |

---

## VSCode-side bindings (keybindings.json)

| Key | Action | When |
|-----|--------|------|
| `Ctrl+h` | Focus left editor group | `editorTextFocus && !terminalFocus` |
| `Ctrl+j` | Focus below editor group | `editorTextFocus && !terminalFocus && !suggestWidgetVisible && !inQuickOpen` |
| `Ctrl+k` | Focus above editor group | `editorTextFocus && !terminalFocus && !suggestWidgetVisible && !inQuickOpen` |
| `Ctrl+l` | Focus right editor group | `editorTextFocus && !terminalFocus` |
| `Ctrl+;` | Focus terminal / focus editor | bidirectional toggle |
