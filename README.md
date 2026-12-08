# Neovim Configuration

Personal modular Neovim configuration built with [lazy.nvim](https://github.com/folke/lazy.nvim), featuring LSP, Treesitter, Telescope, Neo-tree, `snacks.nvim`, and a transparent TokyoNight Moon theme.

> **Acknowledgements:** This configuration was adapted from [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim), which served as the foundation before being refactored into a modular setup.

## Structure

```text
.
├── init.lua                # Entry point (loads lua/config)
└── lua/
    ├── config/
    │   ├── init.lua        # Loads core modules in order
    │   ├── globals.lua     # Leader key (<Space>) & Nerd Font flag
    │   ├── options.lua     # Editor options, splits, folding, sessionoptions
    │   ├── keymaps.lua     # Core keybindings & toggles
    │   ├── autocmds.lua    # Autocommands (e.g. highlight on yank)
    │   └── lazy.lua        # lazy.nvim bootstrap & plugin loader
    └── plugins/            # One file per plugin/concern
```

## Key Features & Plugins

- **Theme & UI:** [tokyonight.nvim](https://github.com/folke/tokyonight.nvim) (`tokyonight-moon`, transparent editor & sidebar), [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) (global statusline), crisp box-drawing split separators, [which-key.nvim](https://github.com/folke/which-key.nvim)
- **QoL & Utilities:** [snacks.nvim](https://github.com/folke/snacks.nvim) (floating terminals, bottom-right notifications, indent guides, lazygit, bigfile/quickfile, word highlights)
- **Navigation & Search:** [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim), [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim), [auto-session](https://github.com/rmagatti/auto-session)
- **LSP, Completion & Syntax:** `nvim-lspconfig`, `mason.nvim`, `lazydev.nvim`, [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) + `LuaSnip`, [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
- **Formatting & Linting:** [conform.nvim](https://github.com/stevearc/conform.nvim) (manual format + toggleable format-on-save), [nvim-lint](https://github.com/mfussenegger/nvim-lint), [vim-sleuth](https://github.com/tpope/vim-sleuth)
- **Editing & Git:** [mini.nvim](https://github.com/echasnovski/mini.nvim), [nvim-autopairs](https://github.com/windwp/nvim-autopairs), [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim), [todo-comments.nvim](https://github.com/folke/todo-comments.nvim)
- **Extras:** [kulala.nvim](https://github.com/dont-be-evil-company/kulala.nvim) (HTTP/REST client), [markview.nvim](https://github.com/OXY2DEV/markview.nvim) (Markdown preview), optional `nvim-dap` (disabled by default in `lua/plugins/debug.lua`)

## Notable Keymaps

Leader key is `<Space>`. Press `<Space>` and wait for `which-key` to browse all mapped groups.

| Keymap | Description |
| --- | --- |
| `jj` (Insert) | Escape to Normal mode |
| `<C-h/j/k/l>` | Navigate between window splits |
| `<C-BS>` / `<C-Del>` (Insert/Cmd) | Delete word backward / forward |
| `\` | Toggle/reveal Neo-tree file explorer |
| `<leader>tt` / `<leader>th` | Toggle floating terminal / hide all terminals (`:TermHideAll`) |
| `<leader>f` / `<leader>tf` | Format buffer / toggle autoformat-on-save |
| `<leader>d` / `<leader>td` | Open line diagnostics float / toggle diagnostic virtual text |
| `<leader>tm` | Toggle mouse support (disabled by default) |
| `<leader>y` / `<leader>p` | Yank to / paste from system clipboard |
| `<leader>gg` / `<leader>gB` | Open LazyGit / open in Git browser |
| `<leader>un` / `<leader>uN` | Dismiss notifications / view notification history |

## Requirements

- Neovim >= 0.10 (tested on 0.12)
- `git`, `make`, a C compiler (`gcc`/`clang`), `ripgrep`, `fd`
- A [Nerd Font](https://www.nerdfonts.com/) configured in your terminal
- System clipboard tool (`wl-clipboard` on Wayland or `xclip`/`xsel` on X11)

## Installation

Back up any existing Neovim config, then clone into `~/.config/nvim`:

```bash
git clone <your-repo-url> ~/.config/nvim
nvim
```

`lazy.nvim` will automatically bootstrap and install plugins on first launch. Run `:checkhealth` to verify your environment.
