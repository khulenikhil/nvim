# My neovim setup

## Setup

```sh
sudo dnf install -y neovim python3-neovim
git clone https://github.com/khulenikhil/nvim.git ~/.config/nvim
```

Install the configured LSP servers/formatters with
`:MasonInstall ty gopls golangci-lint-langserver lua-language-server typescript-language-server terraform-ls bash-language-server rust-analyzer clangd stylua prettierd shfmt`
(some are also available as system/cargo packages). The `<leader>w`
workspace switcher additionally needs tmux and a `workspaceup` shell
function.

## Colorscheme: Ayu (hand-ported, no plugin)

`colors/ayu*.lua` + `lua/ayu/{init,palette}.lua` — canonical
[ayu](https://ayutheme.com/) colors with no ayu plugin installed.

- `:colorscheme ayu` — follows `'background'` (dark → ayu-dark, light → ayu-light)
- `:colorscheme ayu-dark` / `ayu-mirage` / `ayu-light` — pin a variant (also sets `'background'`)

Tweak colors in `lua/ayu/palette.lua` (single source; alpha upstream
colors are pre-blended to solid hex there). Groups cover core UI,
legacy syntax, Treesitter `@*`, LSP/diagnostics, terminal colors, and
the plugins in this config (Snacks, gitsigns, nvim-cmp, navic,
render-markdown, Mason, LuaSnip). Lualine follows via
`lua/ayu/lualine.lua` + `lua/lualine/themes/ayu*.lua` (`theme = "auto"`).
