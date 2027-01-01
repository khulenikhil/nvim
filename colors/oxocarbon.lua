-- oxocarbon: near-black dark colorscheme inspired by Oxocarbon
-- (carbonfox-derived, purer black). Background/UI stay neutral black by
-- design; syntax carries stronger color + style differentiation
-- (italic keywords/types, bold functions/constants, dim operators).
-- Colors are tuned slightly darker/desaturated for non-retina displays
-- (less bloom at low DPI; bold/italic carry the differentiation), while
-- comments/operators are lifted a touch so thin strokes stay legible.
local p = {
    bg = "#101010",
    bg0 = "#0c0c0c",
    panel = "#1c1c1c",
    current = "#262626",
    fg = "#dcdcdc",
    fg_dim = "#a3a3a3",
    comment = "#959595",
    border = "#2e2e2e",
    sel = "#383838",
    accent = "#639fdc",
    keyword = "#b49ad6",
    string = "#5da866",
    number = "#d9a84f",
    constant = "#e095b5",
    variable = "#dcdcdc",
    property = "#6fb9cf",
    type = "#45b39c",
    operator = "#949494",
    red = "#d94f83",
    orange = "#cc7f52",
    yellow = "#d0af5e",
    green = "#5da866",
    purple = "#b49ad6",
    cyan = "#45b39c",
    blue = "#639fdc",
    pink = "#e095b5",
}

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
end
vim.g.colors_name = "oxocarbon"

local function hi(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
end

local function link(group, target)
    vim.api.nvim_set_hl(0, group, { link = target })
end

-- Core UI -------------------------------------------------------------------
hi("Normal", { fg = p.fg, bg = p.bg })
hi("NormalNC", { fg = p.fg_dim, bg = p.bg })
hi("NormalFloat", { fg = p.fg, bg = p.bg0 })
hi("FloatBorder", { fg = p.border, bg = p.bg0 })
hi("SignColumn", { fg = p.comment, bg = p.bg })
hi("LineNr", { fg = p.comment, bg = p.bg })
hi("CursorLineNr", { fg = p.accent, bg = p.current, bold = true })
hi("CursorLine", { bg = p.current })
hi("CursorLineSign", { fg = p.comment, bg = p.current })
hi("ColorColumn", { bg = p.panel })
hi("Visual", { bg = p.sel })
link("VisualNOS", "Visual")
hi("Search", { fg = p.bg0, bg = p.yellow, bold = true })
hi("IncSearch", { fg = p.bg0, bg = p.orange, bold = true })
hi("CurSearch", { fg = p.bg0, bg = p.orange, bold = true })
hi("MatchParen", { fg = p.accent, bg = p.panel, bold = true })
hi("Pmenu", { fg = p.fg, bg = p.panel })
hi("PmenuSel", { fg = p.fg, bg = p.sel, bold = true })
hi("PmenuKind", { fg = p.fg_dim, bg = p.panel })
hi("PmenuExtra", { fg = p.comment, bg = p.panel })
hi("PmenuSbar", { bg = p.bg0 })
hi("PmenuThumb", { bg = p.comment })
hi("StatusLine", { fg = p.fg, bg = p.panel })
hi("StatusLineNC", { fg = p.comment, bg = p.bg0 })
hi("TabLine", { fg = p.fg_dim, bg = p.bg0 })
hi("TabLineSel", { fg = p.accent, bg = p.panel, bold = true })
hi("TabLineFill", { bg = p.bg0 })
hi("WinSeparator", { fg = p.border })
hi("Folded", { fg = p.comment, bg = p.panel, italic = true })
hi("FoldColumn", { fg = p.comment, bg = p.bg })
hi("Title", { fg = p.accent, bold = true })
hi("Directory", { fg = p.accent })
hi("WarningMsg", { fg = p.orange })
hi("ErrorMsg", { fg = p.red, bold = true })
hi("MoreMsg", { fg = p.green })
hi("Question", { fg = p.green })
hi("Conceal", { fg = p.comment })
hi("NonText", { fg = p.comment })
hi("SpecialKey", { fg = p.comment })
hi("Whitespace", { fg = p.border })
hi("SpellBad", { undercurl = true, sp = p.red })
hi("SpellCap", { undercurl = true, sp = p.yellow })
hi("SpellRare", { undercurl = true, sp = p.purple })
hi("SpellLocal", { undercurl = true, sp = p.blue })

-- Syntax (legacy groups) -----------------------------------------------------
hi("Comment", { fg = p.comment, italic = true })
hi("Constant", { fg = p.constant, bold = true })
hi("String", { fg = p.string })
link("Character", "String")
hi("Number", { fg = p.number, bold = true })
hi("Boolean", { fg = p.number, bold = true })
hi("Float", { fg = p.number, bold = true })
hi("Identifier", { fg = p.variable })
hi("Function", { fg = p.accent, bold = true })
hi("Statement", { fg = p.keyword, italic = true })
hi("Conditional", { fg = p.keyword, italic = true })
hi("Repeat", { fg = p.keyword, italic = true })
hi("Label", { fg = p.keyword, italic = true })
hi("Operator", { fg = p.operator })
hi("Keyword", { fg = p.keyword, italic = true })
hi("Exception", { fg = p.red, bold = true, italic = true })
hi("PreProc", { fg = p.pink })
hi("Include", { fg = p.pink })
hi("Define", { fg = p.pink })
hi("Macro", { fg = p.pink })
hi("PreCondit", { fg = p.pink })
hi("Type", { fg = p.type, italic = true })
hi("StorageClass", { fg = p.type, bold = true, italic = true })
hi("Structure", { fg = p.type, italic = true })
hi("Typedef", { fg = p.type, italic = true })
hi("Special", { fg = p.accent })
hi("SpecialChar", { fg = p.pink, bold = true })
hi("Tag", { fg = p.keyword, bold = true })
hi("Delimiter", { fg = p.operator })
hi("Underlined", { fg = p.accent, underline = true })
hi("Ignore", { fg = p.comment })
hi("Error", { fg = p.red, bold = true })
hi("Todo", { fg = p.bg0, bg = p.yellow, bold = true })

-- Treesitter -----------------------------------------------------------------
hi("@variable", { fg = p.variable })
hi("@variable.builtin", { fg = p.red, italic = true })
hi("@variable.parameter", { fg = p.fg_dim, italic = true })
hi("@variable.member", { fg = p.property })
hi("@property", { fg = p.property })
hi("@constant", { fg = p.constant, bold = true })
hi("@constant.builtin", { fg = p.orange, bold = true })
hi("@constant.macro", { fg = p.purple })
hi("@string", { fg = p.string })
hi("@string.regexp", { fg = p.yellow })
hi("@string.escape", { fg = p.pink, bold = true })
hi("@number", { fg = p.number, bold = true })
hi("@boolean", { fg = p.number, bold = true })
hi("@float", { fg = p.number, bold = true })
hi("@function", { fg = p.accent, bold = true })
hi("@function.builtin", { fg = p.pink, bold = true, italic = true })
hi("@function.call", { fg = p.accent, bold = true })
hi("@function.method", { fg = p.accent, bold = true })
hi("@constructor", { fg = p.orange, bold = true })
hi("@keyword", { fg = p.keyword, italic = true })
hi("@keyword.function", { fg = p.keyword, italic = true })
hi("@keyword.return", { fg = p.keyword, italic = true })
hi("@keyword.operator", { fg = p.keyword, italic = true })
hi("@keyword.import", { fg = p.purple })
hi("@operator", { fg = p.operator })
hi("@type", { fg = p.type, italic = true })
hi("@type.builtin", { fg = p.cyan, italic = true })
hi("@type.definition", { fg = p.type, italic = true })
hi("@module", { fg = p.yellow })
hi("@namespace", { fg = p.yellow })
hi("@tag", { fg = p.keyword, bold = true })
hi("@tag.attribute", { fg = p.property, italic = true })
hi("@tag.delimiter", { fg = p.operator })
hi("@punctuation", { fg = p.operator })
hi("@punctuation.bracket", { fg = p.operator })
hi("@punctuation.delimiter", { fg = p.operator })
hi("@comment", { fg = p.comment, italic = true })
hi("@label", { fg = p.keyword, italic = true })
hi("@exception", { fg = p.red, bold = true, italic = true })
hi("@include", { fg = p.pink })
hi("@preproc", { fg = p.pink })
hi("@field", { fg = p.property })
hi("@parameter", { fg = p.fg_dim, italic = true })
hi("@markup.heading", { fg = p.accent, bold = true })
hi("@markup.link", { fg = p.accent, underline = true })
hi("@markup.list", { fg = p.pink })
hi("@markup.quote", { fg = p.comment, italic = true })
hi("@markup.raw", { fg = p.string })

-- Diagnostics ----------------------------------------------------------------
local diag = {
    Error = { fg = p.red, bg = "#311a24" },
    Warn = { fg = p.yellow, bg = "#2e281b" },
    Info = { fg = p.blue, bg = "#1e2832" },
    Hint = { fg = p.purple, bg = "#28252e" },
    Ok = { fg = p.green, bg = "#1b281d" },
}
for sev, c in pairs(diag) do
    hi("Diagnostic" .. sev, { fg = c.fg })
    hi("DiagnosticVirtualText" .. sev, { fg = c.fg, bg = c.bg })
    hi("DiagnosticUnderline" .. sev, { undercurl = true, sp = c.fg })
    hi("DiagnosticFloating" .. sev, { fg = c.fg, bg = p.bg0 })
    hi("DiagnosticSign" .. sev, { fg = c.fg, bg = p.bg })
end
hi("DiagnosticDeprecated", { fg = p.comment, strikethrough = true })
hi("DiagnosticUnnecessary", { fg = p.comment, strikethrough = true })

-- GitSigns -------------------------------------------------------------------
hi("GitSignsAdd", { fg = p.green })
hi("GitSignsChange", { fg = p.yellow })
hi("GitSignsDelete", { fg = p.red })
hi("GitSignsAddLn", { fg = p.green, bg = "#1b281d" })
hi("GitSignsChangeLn", { fg = p.yellow, bg = "#2e281b" })
hi("GitSignsDeleteLn", { fg = p.red, bg = "#311a24" })

-- blink.cmp + navic kinds -----------------------------------------------------
local kinds = {
    Text = p.fg_dim, Method = p.accent, Function = p.accent, Constructor = p.orange,
    Field = p.property, Variable = p.variable, Class = p.purple, Interface = p.cyan,
    Module = p.type, Property = p.property, Unit = p.orange, Value = p.number,
    Enum = p.type, Keyword = p.keyword, Snippet = p.pink, Color = p.orange,
    File = p.accent, Reference = p.fg_dim, Folder = p.accent, EnumMember = p.constant,
    Constant = p.constant, Struct = p.type, Event = p.orange, Operator = p.operator,
    TypeParameter = p.type,
}
hi("BlinkCmpKind", { fg = p.fg })
hi("BlinkCmpKindDefault", { fg = p.fg_dim })
hi("BlinkCmpLabel", { fg = p.fg, bg = p.panel })
hi("BlinkCmpLabelMatch", { fg = p.accent, bold = true })
hi("BlinkCmpLabelDeprecated", { fg = p.comment, strikethrough = true })
hi("BlinkCmpLabelDetail", { fg = p.fg_dim, italic = true })
hi("BlinkCmpLabelDescription", { fg = p.fg_dim, italic = true })
hi("BlinkCmpSource", { fg = p.fg_dim, italic = true })
hi("BlinkCmpMenu", { fg = p.fg, bg = p.panel })
hi("BlinkCmpMenuBorder", { fg = p.border, bg = p.panel })
hi("BlinkCmpMenuSelection", { fg = p.fg, bg = p.sel, bold = true })
hi("BlinkCmpDoc", { fg = p.fg, bg = p.bg0 })
hi("BlinkCmpDocBorder", { fg = p.border, bg = p.bg0 })
hi("BlinkCmpGhostText", { fg = p.comment, italic = true })
hi("BlinkCmpSignatureHelp", { fg = p.fg, bg = p.bg0 })
hi("BlinkCmpSignatureHelpBorder", { fg = p.border, bg = p.bg0 })
for kind, color in pairs(kinds) do
    hi("BlinkCmpKind" .. kind, { fg = color })
    hi("NavicIcons" .. kind, { fg = color })
end
hi("NavicText", { fg = p.fg })
hi("NavicSeparator", { fg = p.comment })

-- Snacks picker / Mason -------------------------------------------------------
hi("SnacksPickerSelected", { fg = p.accent, bg = p.sel, bold = true })
hi("SnacksPickerMatch", { fg = p.accent, bold = true })
hi("SnacksPickerDir", { fg = p.comment })
hi("SnacksPickerFile", { fg = p.fg })
hi("MasonHeader", { fg = p.bg0, bg = p.accent, bold = true })
hi("MasonHeaderSecondary", { fg = p.accent, bg = p.panel })
hi("MasonHighlight", { fg = p.accent })
hi("MasonHighlightBlock", { fg = p.bg0, bg = p.accent, bold = true })
hi("MasonMuted", { fg = p.comment })

-- Terminal --------------------------------------------------------------------
local term = {
    p.bg0, p.red, p.green, p.yellow, p.blue, p.purple, p.cyan, p.fg_dim,
    p.comment, p.pink, p.green, p.yellow, p.accent, p.purple, p.cyan, p.fg,
}
for i, c in ipairs(term) do
    vim.g["terminal_color_" .. (i - 1)] = c
end
