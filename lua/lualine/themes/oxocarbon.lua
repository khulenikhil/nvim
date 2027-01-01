-- oxocarbon lualine theme
local p = {
    bg = "#101010",
    bg0 = "#0c0c0c",
    panel = "#1c1c1c",
    fg = "#e8e8e8",
    fg_dim = "#b8b8b8",
    accent = "#6db3f2",
    green = "#69c46f",
    yellow = "#e0be6a",
    orange = "#e08a5a",
    purple = "#c4a7e7",
}
return {
    normal = {
        a = { bg = p.accent, fg = p.bg0, gui = "bold" },
        b = { bg = p.panel, fg = p.fg },
        c = { bg = p.bg0, fg = p.fg },
    },
    insert = {
        a = { bg = p.green, fg = p.bg0, gui = "bold" },
        b = { bg = p.panel, fg = p.fg },
        c = { bg = p.bg0, fg = p.fg },
    },
    visual = {
        a = { bg = p.purple, fg = p.bg0, gui = "bold" },
        b = { bg = p.panel, fg = p.fg },
        c = { bg = p.bg0, fg = p.fg },
    },
    replace = {
        a = { bg = p.orange, fg = p.bg0, gui = "bold" },
        b = { bg = p.panel, fg = p.fg },
        c = { bg = p.bg0, fg = p.fg },
    },
    command = {
        a = { bg = p.yellow, fg = p.bg0, gui = "bold" },
        b = { bg = p.panel, fg = p.fg },
        c = { bg = p.bg0, fg = p.fg },
    },
    inactive = {
        a = { bg = p.bg0, fg = p.fg_dim },
        b = { bg = p.bg0, fg = p.fg_dim },
        c = { bg = p.bg0, fg = p.fg_dim },
    },
}
