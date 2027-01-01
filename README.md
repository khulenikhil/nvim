# My neovim setup

## Setup

```sh
sudo dnf install -y neovim python3-neovim
git clone https://github.com/n-khule/nvim.git ~/.config/nvim
```

## Colorscheme: Ayu (hand-ported, no plugin)

`colors/ayu*.lua` + `lua/ayu/{init,palette}.lua` — canonical
[ayu](https://ayutheme.com/) colors with no ayu plugin installed.

- `:colorscheme ayu` — follows `'background'` (dark → ayu-dark, light → ayu-light)
- `:colorscheme ayu-dark` / `ayu-mirage` / `ayu-light` — pin a variant (also sets `'background'`)

Tweak colors in `lua/ayu/palette.lua` (single source; alpha upstream
colors are pre-blended to solid hex there). Groups cover core UI,
legacy syntax, Treesitter `@*`, LSP/diagnostics, terminal colors, and
the plugins in this config (Snacks, gitsigns, nvim-cmp, navic,
render-markdown, Mason, ipynb, LuaSnip). Lualine follows via
`lua/ayu/lualine.lua` + `lua/lualine/themes/ayu*.lua` (`theme = "auto"`).
