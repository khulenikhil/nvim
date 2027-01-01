-- Lualine theme built from lua/ayu/palette.lua, so the statusline
-- tracks the modern Ayu palette (lualine's bundled ayu themes use
-- the old ayu-vim colors). Loaded via theme = "auto" ->
-- lua/lualine/themes/ayu*.lua, which follows g:colors_name.
local M = {}

function M.theme(variant)
    variant = variant or (vim.o.background == "light" and "light" or "dark")
    local p = require("ayu.palette")[variant]
    if not p then
        return {}
    end

    local bg = p.bg
    local mid = { fg = p.fg, bg = p.bg_panel }
    local center = { fg = p.fg_dim, bg = p.bg }

    return {
        normal = {
            a = { fg = bg, bg = p.entity, gui = "bold" },
            b = mid,
            c = center,
        },
        insert = {
            a = { fg = bg, bg = p.string, gui = "bold" },
            b = mid,
            c = center,
        },
        visual = {
            a = { fg = bg, bg = p.constant, gui = "bold" },
            b = mid,
            c = center,
        },
        replace = {
            a = { fg = bg, bg = p.markup, gui = "bold" },
            b = mid,
            c = center,
        },
        command = {
            a = { fg = bg, bg = p.keyword, gui = "bold" },
            b = mid,
            c = center,
        },
        terminal = {
            a = { fg = bg, bg = p.accent, gui = "bold" },
            b = mid,
            c = center,
        },
        inactive = {
            a = { fg = p.fg_dim, bg = p.bg_dark, gui = "bold" },
            b = { fg = p.fg_dim, bg = p.bg_dark },
            c = { fg = p.fg_dim, bg = p.bg_dark },
        },
    }
end

return M
