# nvim

A single-file Neovim config: `.config/nvim/init.lua`. It needs Neovim 0.11 or newer and uses [lazy.nvim](https://github.com/folke/lazy.nvim), which installs itself the first time Neovim starts.

Install with GNU stow from the repo root: `stow -d dotfiles -t ~ nvim`

## Plugins

| Area | Plugin | Purpose |
|---|---|---|
| UI | lualine.nvim | Status line |
| UI | gitsigns.nvim | Shows git changes in the gutter |
| UI | which-key.nvim | Pop-up that lists keymaps |
| UI | nvim-tree.lua | File tree (replaces netrw) |
| UI | fzf-lua | Fuzzy finder for files and grep |
| Syntax | nvim-treesitter (`main` branch) | Installs parsers; tree-sitter highlighting and indentation are turned on for each file type |
| LSP | nvim-lspconfig | Server configs, enabled with `vim.lsp.enable` |
| LSP | lazydev.nvim | Teaches lua_ls about the Neovim API |
| Completion | blink.cmp | Completion menu (accept with `<C-y>`) |
| Formatting | conform.nvim | Formats on save |

## Languages

| Language | LSP | Formatter |
|---|---|---|
| Lua | lua_ls | stylua |
| Python | basedpyright, ruff | ruff (organize imports + format) |
| Rust | rust_analyzer | rustfmt |
| JS/TS | ts_ls | prettierd, or prettier if prettierd isn't installed |

Tree-sitter parsers are installed for: lua, vim, vimdoc, query, markdown, python, rust, javascript, typescript, tsx, json, yaml, toml, bash and fish.

## External dependencies

These are not installed by the config:

- `git` and a C compiler
- `tree-sitter` CLI, which the nvim-treesitter `main` branch needs to build parsers (`cargo install --locked tree-sitter-cli` or `npm i -g tree-sitter-cli`)
- `fzf`, `ripgrep` and `fd` for fzf-lua
- The language servers and formatters in the tables above
- A Nerd Font for the icons

## Keymaps

The leader key is `<Space>`.

| Key | Action |
|---|---|
| `<leader>e` | Toggle file tree |
| `<leader>f` | Find files |
| `<leader>/` | Live grep |
| `gd` | Go to definition |

LSP defaults built into Neovim 0.11+: `K` hover, `grn` rename, `gra` code action, `grr` references, `gri` implementation, `gO` document symbols, `[d` / `]d` previous/next diagnostic, `<C-s>` signature help (insert mode).

## Options

Line numbers are relative. Search is case-insensitive unless you type a capital letter (smartcase). Undo history is kept after closing a file. Indentation is 2 spaces. The cursor keeps 8 lines of context above and below it (`scrolloff`), and the sign column is always shown.
