-- Custom Ayu colorscheme (https://ayutheme.com/), no plugin required.
-- Entry points are colors/ayu*.lua; tweak colors in lua/ayu/palette.lua.

local M = {}

M.palette = require("ayu.palette")

local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
end

local function link(group, target)
    hl(group, { link = target })
end

function M.load(variant, name)
    variant = variant
        or (vim.o.background == "light" and "light" or "dark")
    local pal = M.palette[variant]
    if not pal then
        vim.notify("ayu: unknown variant " .. tostring(variant), vim.log.levels.ERROR)
        return
    end

    -- Clear first and drop colors_name before touching 'background', so
    -- changing it does not auto-reload the previous scheme mid-load.
    vim.g.colors_name = nil
    vim.cmd("highlight clear")
    if vim.fn.exists("syntax_on") == 1 then
        vim.cmd("syntax reset")
    end
    vim.o.background = pal.background
    vim.o.termguicolors = true

    local p = pal

    -- Editor chrome -------------------------------------------------------
    hl("Normal", { fg = p.fg, bg = p.bg })
    hl("NormalNC", { fg = p.fg, bg = p.bg })
    hl("NormalFloat", { fg = p.fg, bg = p.bg_popup })
    hl("FloatBorder", { fg = p.border, bg = p.bg_popup })
    hl("FloatTitle", { fg = p.accent, bg = p.bg_popup, bold = true })
    hl("SignColumn", { fg = p.fg_dim, bg = "none" })
    hl("FoldColumn", { fg = p.fg_dim, bg = "none" })
    hl("CursorLineFold", { fg = p.fg_dim })
    hl("CursorLineSign", { fg = p.fg_dim })
    hl("LineNr", { fg = p.fg_faint, bg = "none" })
    hl("CursorLineNr", { fg = p.fg_dim, bg = "none", bold = false })
    hl("CursorLine", { bg = p.bg_line })
    hl("CursorColumn", { bg = p.bg_line })
    hl("ColorColumn", { bg = p.bg_line })
    hl("WinSeparator", { fg = p.border, bg = "none" })
    hl("VertSplit", { fg = p.border, bg = "none" })
    hl("StatusLine", { fg = p.fg, bg = p.bg_sunk })
    hl("StatusLineNC", { fg = p.fg_dim, bg = p.bg_dark })
    hl("TabLine", { fg = p.fg_dim, bg = p.bg_dark })
    hl("TabLineSel", { fg = p.fg, bg = p.bg, bold = true })
    hl("TabLineFill", { bg = p.bg_dark })
    hl("Title", { fg = p.fg, bold = true })
    hl("Directory", { fg = p.entity })
    hl("NonText", { fg = p.fg_faint })
    hl("Whitespace", { fg = p.indent })
    hl("SpecialKey", { fg = p.indent_active })
    hl("EndOfBuffer", { fg = p.border })
    hl("Conceal", { fg = p.fg_faint })
    hl("Folded", { fg = p.fg_dim, bg = p.bg_line, italic = true })
    hl("Visual", { bg = p.selection })
    hl("VisualNOS", { bg = p.selection_inactive })
    hl("Search", { fg = p.fg, bg = p.find })
    hl("IncSearch", { fg = p.accent_on, bg = p.accent, bold = true })
    hl("CurSearch", { fg = p.accent_on, bg = p.accent, bold = true })
    hl("MatchParen", { fg = p.fg, bg = p.bracket, bold = true })
    hl("Substitute", { fg = p.accent_on, bg = p.accent, bold = true })
    hl("Pmenu", { fg = p.fg, bg = p.bg_panel })
    hl("PmenuSel", { fg = p.fg, bg = p.selection_ui, bold = true })
    hl("PmenuKind", { fg = p.fg_dim, bg = p.bg_panel })
    hl("PmenuExtra", { fg = p.punct, bg = p.bg_panel })
    hl("PmenuBorder", { fg = p.border, bg = p.bg_panel })
    hl("PmenuSbar", { bg = p.bg_line })
    hl("PmenuThumb", { bg = p.scrollbar })
    hl("WildMenu", { fg = p.accent_on, bg = p.accent, bold = true })
    hl("Cursor", { fg = p.bg, bg = p.accent })
    hl("lCursor", { fg = p.bg, bg = p.accent })
    hl("TermCursor", { fg = p.bg, bg = p.accent })
    hl("Question", { fg = p.accent })
    hl("MoreMsg", { fg = p.string })
    hl("ModeMsg", { fg = p.fg, bold = true })
    hl("WarningMsg", { fg = p.accent, bold = true })
    hl("ErrorMsg", { fg = p.error, bg = p.diff_del_bg, bold = true })
    hl("QuickFixLine", { fg = p.fg, bg = p.selection_ui, bold = true })
    hl("WinBar", { fg = p.fg, bg = p.bg_dark })
    hl("WinBarNC", { fg = p.fg_dim, bg = p.bg_dark })

    -- Core groups several plugins fall back to (gitsigns, Snacks picker)
    hl("Added", { fg = p.added })
    hl("Changed", { fg = p.modified })
    hl("Removed", { fg = p.removed })
    hl("Bold", { bold = true })
    hl("Italic", { italic = true })

    hl("DiffAdd", { bg = p.diff_add_bg })
    hl("DiffChange", { bg = p.diff_change_bg })
    hl("DiffDelete", { bg = p.diff_del_bg })
    hl("DiffText", { fg = p.fg, bg = p.diff_change_bg, bold = true })

    -- Treesitter (@groups; upstream VS Code token colors) -----------------
    hl("@none", { fg = p.fg, bg = "none" })
    hl("@variable", { fg = p.fg })
    hl("@variable.builtin", { fg = p.tag, italic = true })
    hl("@variable.parameter", { fg = p.constant })
    hl("@variable.member", { fg = p.markup })
    hl("@property", { fg = p.markup })
    link("@field", "@property")
    link("@parameter", "@variable.parameter")

    hl("@constant", { fg = p.constant })
    hl("@constant.builtin", { fg = p.constant, italic = true })
    hl("@constant.macro", { fg = p.special })
    hl("@string", { fg = p.string })
    hl("@string.documentation", { fg = p.string })
    hl("@string.escape", { fg = p.regexp })
    hl("@string.regexp", { fg = p.regexp })
    hl("@string.special", { fg = p.string })
    link("@string.special.symbol", "@string")
    hl("@string.special.url", { fg = p.tag, underline = true })
    hl("@character", { fg = p.regexp })
    hl("@character.special", { fg = p.regexp })
    hl("@number", { fg = p.constant })
    hl("@boolean", { fg = p.constant })
    hl("@float", { fg = p.constant })

    hl("@type", { fg = p.entity })
    hl("@type.builtin", { fg = p.tag })
    hl("@type.definition", { fg = p.entity })
    hl("@type.qualifier", { fg = p.keyword })
    hl("@constructor", { fg = p.entity })
    hl("@namespace", { fg = p.string })
    hl("@module", { fg = p.string })

    hl("@function", { fg = p.func })
    hl("@function.builtin", { fg = p.func })
    hl("@function.call", { fg = p.func })
    hl("@function.method", { fg = p.func })
    link("@method", "@function.method")
    hl("@function.macro", { fg = p.special })
    link("@constructor.call", "@function")

    hl("@keyword", { fg = p.keyword })
    hl("@keyword.conditional", { fg = p.keyword })
    hl("@keyword.repeat", { fg = p.keyword })
    hl("@keyword.return", { fg = p.keyword })
    hl("@keyword.exception", { fg = p.keyword })
    hl("@keyword.import", { fg = p.keyword })
    hl("@keyword.type", { fg = p.keyword })
    hl("@keyword.storage", { fg = p.keyword })
    hl("@keyword.function", { fg = p.keyword })
    hl("@keyword.debug", { fg = p.markup })
    hl("@keyword.operator", { fg = p.operator })
    hl("@operator", { fg = p.operator })
    hl("@punctuation", { fg = p.fg })
    hl("@punctuation.bracket", { fg = p.fg })
    hl("@punctuation.delimiter", { fg = p.punct })
    hl("@punctuation.special", { fg = p.fg })

    hl("@comment", { fg = p.comment, italic = true })
    hl("@comment.documentation", { fg = p.comment, italic = true })
    hl("@comment.error", { fg = p.error, bold = true })
    hl("@comment.todo", { fg = p.keyword, bold = true })
    hl("@comment.warning", { fg = p.accent, bold = true })
    hl("@comment.note", { fg = p.tag, bold = true })

    hl("@preproc", { fg = p.special })
    hl("@attribute", { fg = p.special })
    hl("@tag", { fg = p.tag })
    hl("@tag.attribute", { fg = p.func })
    hl("@tag.delimiter", { fg = p.tag_delim })
    hl("@label", { fg = p.keyword })
    hl("@exception", { fg = p.keyword })
    hl("@debug", { fg = p.markup })

    hl("@markup.heading", { fg = p.string, bold = true })
    hl("@markup.heading.1", { fg = p.string, bold = true })
    hl("@markup.heading.2", { fg = p.entity, bold = true })
    hl("@markup.heading.3", { fg = p.func, bold = true })
    hl("@markup.heading.4", { fg = p.keyword, bold = true })
    hl("@markup.heading.5", { fg = p.markup, bold = true })
    hl("@markup.heading.6", { fg = p.constant, bold = true })
    hl("@markup.strong", { fg = p.markup, bold = true })
    hl("@markup.italic", { fg = p.markup, italic = true })
    hl("@markup.strikethrough", { fg = p.special, strikethrough = true })
    hl("@markup.underline", { fg = p.fg, underline = true })
    hl("@markup.link", { fg = p.tag, underline = true })
    hl("@markup.link.label", { fg = p.string })
    hl("@markup.link.url", { fg = p.tag, underline = true })
    hl("@markup.list", { fg = p.func })
    hl("@markup.list.checked", { fg = p.string })
    hl("@markup.list.unchecked", { fg = p.fg_dim })
    hl("@markup.quote", { fg = p.regexp, italic = true })
    hl("@markup.raw", { fg = p.operator, bg = p.bg_panel })
    -- Snacks picker links its Code group to this dotted capture
    hl("@markup.raw.markdown_inline", { fg = p.operator, bg = p.bg_panel })
    hl("@punctuation.special.markdown", { fg = p.fg })
    hl("@markup.math", { fg = p.constant, italic = true })
    hl("@markup.table", { fg = p.tag })

    hl("@diff.plus", { fg = p.added, bg = p.diff_add_bg })
    hl("@diff.minus", { fg = p.removed, bg = p.diff_del_bg })
    hl("@diff.delete", { fg = p.removed })

    hl("SpellBad", { fg = p.error, undercurl = true, sp = p.error })
    hl("SpellCap", { fg = p.accent, undercurl = true, sp = p.accent })
    hl("SpellRare", { fg = p.tag, undercurl = true, sp = p.tag })
    hl("SpellLocal", { fg = p.constant, undercurl = true, sp = p.constant })

    -- Legacy syntax groups (link into the @groups above) ------------------
    link("Identifier", "@variable")
    link("Constant", "@constant")
    link("String", "@string")
    link("Character", "@character")
    link("Number", "@number")
    link("Boolean", "@boolean")
    link("Float", "@float")
    link("Function", "@function")
    link("Statement", "@keyword")
    link("Conditional", "@keyword.conditional")
    link("Repeat", "@keyword.repeat")
    link("Exception", "@keyword.exception")
    link("Keyword", "@keyword")
    link("Operator", "@operator")
    link("Label", "@label")
    link("PreProc", "@preproc")
    link("Include", "@keyword.import")
    link("Define", "@preproc")
    link("Macro", "@function.macro")
    link("PreCondit", "@preproc")
    link("Type", "@type")
    link("StorageClass", "@keyword.type")
    link("Structure", "@type")
    link("Typedef", "@type.definition")
    hl("Special", { fg = p.special })
    link("SpecialChar", "@string.escape")
    link("SpecialComment", "@comment.documentation")
    link("Tag", "@tag")
    link("Delimiter", "@punctuation.delimiter")
    link("Comment", "@comment")
    link("Debug", "@debug")
    hl("Underlined", { fg = p.tag, underline = true })
    hl("Ignore", { fg = p.comment })
    hl("Error", { fg = p.error, bold = true })
    link("Todo", "@comment.todo")
    link("diffAdded", "DiffAdd")
    link("diffChanged", "DiffChange")
    link("diffRemoved", "DiffDelete")

    -- Diagnostics + LSP ---------------------------------------------------
    hl("DiagnosticError", { fg = p.error })
    hl("DiagnosticWarn", { fg = p.accent })
    hl("DiagnosticInfo", { fg = p.tag })
    hl("DiagnosticHint", { fg = p.fg_dim })
    hl("DiagnosticOk", { fg = p.added })
    hl("DiagnosticDeprecated", { fg = p.comment, strikethrough = true })
    hl("DiagnosticUnnecessary", { fg = p.comment, strikethrough = true })
    for _, sev in ipairs({
        { "Error", p.error },
        { "Warn", p.accent },
        { "Info", p.tag },
        { "Hint", p.fg_dim },
        { "Ok", p.added },
    }) do
        hl("DiagnosticVirtualText" .. sev[1], { fg = sev[2] })
        hl("DiagnosticUnderline" .. sev[1], { fg = sev[2], undercurl = true, sp = sev[2] })
        hl("DiagnosticFloating" .. sev[1], { fg = sev[2], bg = p.bg_popup })
        hl("DiagnosticSign" .. sev[1], { fg = sev[2] })
    end
    hl("DiagnosticFloatingError", { fg = p.error, bg = p.bg_popup })
    hl("DiagnosticFloatingWarn", { fg = p.accent, bg = p.bg_popup })
    hl("DiagnosticFloatingInfo", { fg = p.tag, bg = p.bg_popup })
    hl("DiagnosticFloatingHint", { fg = p.fg_dim, bg = p.bg_popup })
    hl("DiagnosticFloatingOk", { fg = p.added, bg = p.bg_popup })

    link("LspDiagnosticsDefaultError", "DiagnosticError")
    link("LspDiagnosticsDefaultWarning", "DiagnosticWarn")
    link("LspDiagnosticsDefaultInformation", "DiagnosticInfo")
    link("LspDiagnosticsDefaultHint", "DiagnosticHint")
    hl("LspCodeLens", { fg = p.fg_dim, italic = true })
    hl("LspCodeLensVirtualText", { fg = p.comment, italic = true })
    hl("LspInlayHint", { fg = p.fg_dim, italic = true })
    hl("LspReferenceText", { bg = p.word_highlight })
    hl("LspReferenceRead", { bg = p.bracket })
    hl("LspReferenceWrite", { bg = p.selection_inactive, bold = true })
    hl("LspSignatureActiveParameter", { fg = p.fg, bg = p.selection_ui, bold = true })

    hl("@lsp.type.class", { fg = p.entity })
    hl("@lsp.type.interface", { fg = p.tag })
    hl("@lsp.type.enum", { fg = p.entity })
    hl("@lsp.type.struct", { fg = p.entity })
    hl("@lsp.type.type", { fg = p.entity })
    hl("@lsp.type.typeParameter", { fg = p.tag })
    hl("@lsp.type.builtinType", { fg = p.tag })
    hl("@lsp.type.defaultLibrary", { fg = p.tag })
    hl("@lsp.type.enumMember", { fg = p.regexp })
    hl("@lsp.type.function", { fg = p.func })
    hl("@lsp.type.method", { fg = p.func })
    hl("@lsp.type.macro", { fg = p.special })
    hl("@lsp.type.decorator", { fg = p.special })
    hl("@lsp.type.property", { fg = p.markup })
    hl("@lsp.type.parameter", { fg = p.constant })
    hl("@lsp.type.namespace", { fg = p.string })
    hl("@lsp.type.event", { fg = p.operator })
    hl("@lsp.type.keyword", { fg = p.keyword })
    hl("@lsp.type.number", { fg = p.constant })
    hl("@lsp.type.operator", { fg = p.operator })
    hl("@lsp.type.string", { fg = p.string })
    hl("@lsp.type.comment", { fg = p.comment, italic = true })
    hl("@lsp.type.variable", { fg = p.fg })
    hl("@lsp.mod.readonly", { fg = p.constant })
    hl("@lsp.mod.defaultLibrary", { fg = p.tag })
    hl("@lsp.mod.documentation", { fg = p.comment, italic = true })
    hl("@lsp.typemod.function.defaultLibrary", { fg = p.func })
    hl("@lsp.typemod.variable.defaultLibrary", { fg = p.tag, italic = true })

    -- Git (gitsigns generates {Staged}{Add|Change|Delete|ChangeDelete|
    -- TopDelete|Untracked}{'','Nr','Ln','Cul'}; staged links to unstaged)
    local git_kinds = {
        Add = p.added, Change = p.modified, Delete = p.removed,
        ChangeDelete = p.modified, TopDelete = p.removed, Untracked = p.added,
    }
    local git_ln_bg = {
        Add = p.diff_add_bg, Change = p.diff_change_bg,
        Delete = p.diff_del_bg, ChangeDelete = p.diff_change_bg,
        TopDelete = p.diff_del_bg, Untracked = p.diff_add_bg,
    }
    for kind, color in pairs(git_kinds) do
        hl("GitSigns" .. kind, { fg = color })
        hl("GitSigns" .. kind .. "Nr", { fg = color })
        hl("GitSigns" .. kind .. "Cul", { fg = color, bold = true })
        if kind ~= "Delete" and kind ~= "TopDelete" then
            hl("GitSigns" .. kind .. "Ln", { fg = p.fg, bg = git_ln_bg[kind] })
        end
        link("GitSignsStaged" .. kind, "GitSigns" .. kind)
        link("GitSignsStaged" .. kind .. "Nr", "GitSigns" .. kind .. "Nr")
        link("GitSignsStaged" .. kind .. "Cul", "GitSigns" .. kind .. "Cul")
        if kind ~= "Delete" and kind ~= "TopDelete" then
            link("GitSignsStaged" .. kind .. "Ln", "GitSigns" .. kind .. "Ln")
        end
    end
    hl("GitSignsDiffStaged", { fg = p.fg_dim })
    hl("GitSignsCurrentLineBlame", { fg = p.comment, italic = true })
    hl("GitSignsAddPreview", { fg = p.added, bg = p.diff_add_bg })
    hl("GitSignsChangePreview", { fg = p.modified, bg = p.diff_change_bg })
    hl("GitSignsDeletePreview", { fg = p.removed, bg = p.diff_del_bg })
    hl("GitSignsNoEOLPreview", { fg = p.constant })
    hl("GitSignsAddInline", { fg = p.fg, bg = p.diff_add_bg_strong, bold = true })
    hl("GitSignsChangeInline", { fg = p.fg, bg = p.selection, bold = true })
    hl("GitSignsDeleteInline", { fg = p.fg, bg = p.diff_del_bg_strong, bold = true })
    link("GitSignsAddLnInline", "GitSignsAddInline")
    link("GitSignsChangeLnInline", "GitSignsChangeInline")
    link("GitSignsDeleteLnInline", "GitSignsDeleteInline")
    hl("GitSignsDeleteVirtLn", { fg = p.removed, bg = p.diff_del_bg })
    link("GitSignsDeleteVirtLnInLine", "GitSignsDeleteLnInline")
    link("GitSignsVirtLnum", "GitSignsDeleteVirtLn")

    -- nvim-cmp / navic kinds ------------------------------------------------
    local kinds = {
        Text = p.fg, Method = p.func, Function = p.func, Constructor = p.func,
        Field = p.markup, Variable = p.fg, Class = p.entity, Interface = p.tag,
        Module = p.string, Property = p.markup, Unit = p.operator,
        Value = p.constant, Enum = p.entity, Keyword = p.keyword,
        Snippet = p.regexp, Color = p.string, File = p.tag, Reference = p.fg_dim,
        Folder = p.string, EnumMember = p.regexp, Constant = p.constant,
        Struct = p.entity, Event = p.operator, Operator = p.operator,
        TypeParameter = p.tag, Null = p.constant, Namespace = p.string,
        Package = p.string, Object = p.special, Keymap = p.keyword,
    }
    hl("CmpItemKind", { fg = p.fg })
    hl("CmpItemKindDefault", { fg = p.fg_dim })
    hl("CmpItemAbbr", { fg = p.fg, bg = p.bg_panel })
    hl("CmpItemAbbrMatch", { fg = p.accent, bold = true })
    hl("CmpItemAbbrMatchFuzzy", { fg = p.accent, bold = true })
    hl("CmpItemAbbrDeprecated", { fg = p.comment, strikethrough = true })
    hl("CmpItemMenu", { fg = p.fg_dim, italic = true })
    hl("CmpBorder", { fg = p.border, bg = p.bg_panel })
    for kind, color in pairs(kinds) do
        hl("CmpItemKind" .. kind, { fg = color })
        -- nvim-cmp derives the icon group this way
        hl("CmpItemKind" .. kind .. "Icon", { fg = color })
    end

    hl("NavicText", { fg = p.fg })
    hl("NavicSeparator", { fg = p.fg_dim })
    hl("NavicLocationSeparator", { fg = p.fg_dim })
    for kind, color in pairs(kinds) do
        if kind ~= "Text" then
            hl("NavicIcons" .. kind, { fg = color })
        end
    end
    hl("NavicIconsFile", { fg = p.tag })

    -- Snacks --------------------------------------------------------------
    hl("SnacksPickerSelected", { fg = p.fg, bg = p.selection_ui, bold = true })
    hl("SnacksPickerMatch", { fg = p.accent, bold = true })
    hl("SnacksPickerFile", { fg = p.fg })
    hl("SnacksPickerDir", { fg = p.fg_dim })
    hl("SnacksPickerDirectory", { fg = p.fg_dim })
    hl("SnacksPickerLabel", { fg = p.tag })
    hl("SnacksPickerPrompt", { fg = p.keyword })
    hl("SnacksPickerInput", { fg = p.fg, bg = p.bg_popup })
    hl("SnacksPickerInputBorder", { fg = p.border, bg = p.bg_popup })
    hl("SnacksPickerPreview", { fg = p.fg, bg = p.bg_popup })
    hl("SnacksPickerPreviewTitle", { fg = p.accent, bg = p.bg_popup, bold = true })
    hl("SnacksPickerList", { fg = p.fg, bg = p.bg_popup })
    hl("SnacksPickerIcon", { fg = p.entity })
    hl("SnacksPickerIconDirectory", { fg = p.entity })
    hl("SnacksPickerIconFile", { fg = p.tag })
    hl("SnacksPickerCurrent", { fg = p.accent })
    hl("SnacksPickerUnselected", { fg = p.fg })
    hl("SnacksExplorerFile", { fg = p.fg })
    hl("SnacksExplorerDirectory", { fg = p.entity })
    hl("SnacksExplorerSymlink", { fg = p.tag, italic = true })
    hl("SnacksExplorerTitle", { fg = p.fg, bold = true })
    hl("SnacksIndent", { fg = p.indent })
    hl("SnacksIndentScope", { fg = p.indent_active })
    hl("SnacksBackdrop", { fg = p.fg_faint })
    hl("SnacksWinBar", { fg = p.fg_dim, bg = p.bg_dark })
    hl("SnacksWinBarSeparator", { fg = p.border, bg = p.bg_dark })
    hl("SnacksInputIcon", { fg = p.accent })
    hl("SnacksInputBorder", { fg = p.border })
    hl("SnacksInputTitle", { fg = p.accent, bold = true })
    hl("SnacksNotifyInfo", { fg = p.fg, bg = p.bg_popup })
    hl("SnacksNotifyWarn", { fg = p.fg, bg = p.bg_popup })
    hl("SnacksNotifyError", { fg = p.fg, bg = p.bg_popup })
    hl("SnacksNotifyDebug", { fg = p.fg, bg = p.bg_popup })
    hl("SnacksNotifyTrace", { fg = p.fg, bg = p.bg_popup })
    hl("SnacksNotifyIconInfo", { fg = p.tag })
    hl("SnacksNotifyIconWarn", { fg = p.accent })
    hl("SnacksNotifyIconError", { fg = p.error })
    hl("SnacksNotifyIconDebug", { fg = p.constant })
    hl("SnacksNotifyIconTrace", { fg = p.markup })
    hl("SnacksNotifyTitleInfo", { fg = p.tag })
    hl("SnacksNotifyTitleWarn", { fg = p.accent })
    hl("SnacksNotifyTitleError", { fg = p.error })
    hl("SnacksNotifyTitleDebug", { fg = p.constant })
    hl("SnacksNotifyTitleTrace", { fg = p.markup })
    hl("SnacksNotifyBorderInfo", { fg = p.tag })
    hl("SnacksNotifyBorderWarn", { fg = p.accent })
    hl("SnacksNotifyBorderError", { fg = p.error })
    hl("SnacksNotifyBorderDebug", { fg = p.constant })
    hl("SnacksNotifyBorderTrace", { fg = p.markup })
    hl("SnacksDashboardHeader", { fg = p.func })
    hl("SnacksDashboardIcon", { fg = p.accent })
    hl("SnacksDashboardKey", { fg = p.keyword })
    hl("SnacksDashboardDesc", { fg = p.fg })
    hl("SnacksDashboardFile", { fg = p.tag })
    hl("SnacksDashboardDir", { fg = p.fg_dim })
    hl("SnacksDashboardFooter", { fg = p.comment, italic = true })
    hl("SnacksDashboardSpecial", { fg = p.special })
    hl("SnacksDashboardTitle", { fg = p.entity, bold = true })
    hl("SnacksDashboardTerminal", { fg = p.fg_dim, bg = p.bg_dark })
    hl("SnacksStatusLine", { fg = p.fg, bg = p.bg_sunk })
    -- Snacks leaves these undefined / linked to near-invisible NonText
    hl("SnacksPickerListCursorLine", { fg = p.fg, bg = p.selection_inactive })
    hl("SnacksPickerPreviewCursorLine", { fg = p.fg, bg = p.selection_inactive })
    hl("SnacksPickerGitStatusUntracked", { fg = p.added })
    hl("SnacksPickerGitStatusIgnored", { fg = p.ignored })
    hl("SnacksPickerGitStatusStaged", { fg = p.fg_dim })
    -- Hidden/ignored paths default-link to NonText; keep them readable
    hl("SnacksPickerPathHidden", { fg = p.fg_dim })
    hl("SnacksPickerPathIgnored", { fg = p.fg_dim })
    hl("SnacksPickerTotals", { fg = p.fg_dim })
    hl("SnacksIndentChunk", { fg = p.indent_active })
    hl("SnacksStatusColumnMark", { fg = p.fg_dim })
    hl("SnacksDim", { fg = p.comment, italic = true })
    hl("SnacksDimScope", { fg = p.comment })

    -- render-markdown -------------------------------------------------------
    hl("RenderMarkdownH1", { fg = p.string, bold = true })
    hl("RenderMarkdownH2", { fg = p.entity, bold = true })
    hl("RenderMarkdownH3", { fg = p.func, bold = true })
    hl("RenderMarkdownH4", { fg = p.keyword, bold = true })
    hl("RenderMarkdownH5", { fg = p.markup, bold = true })
    hl("RenderMarkdownH6", { fg = p.constant, bold = true })
    for i = 1, 6 do
        hl("RenderMarkdownH" .. i .. "Bg", { bg = p.bg_line })
    end
    hl("RenderMarkdownCode", { fg = p.fg, bg = p.bg_panel })
    hl("RenderMarkdownCodeInline", { fg = p.operator, bg = p.bg_panel })
    hl("RenderMarkdownBullet", { fg = p.func })
    hl("RenderMarkdownDash", { fg = p.fg_dim })
    hl("RenderMarkdownQuote", { fg = p.regexp, italic = true })
    hl("RenderMarkdownTableHead", { fg = p.entity, bold = true })
    hl("RenderMarkdownTableRow", { fg = p.fg })
    hl("RenderMarkdownTableFill", { bg = p.bg_dark })
    hl("RenderMarkdownMath", { fg = p.constant })
    hl("RenderMarkdownHtml", { fg = p.tag })
    hl("RenderMarkdownTodo", { fg = p.keyword, bold = true })
    hl("RenderMarkdownUnchecked", { fg = p.fg_dim })
    hl("RenderMarkdownChecked", { fg = p.string })
    hl("RenderMarkdownListMarker", { fg = p.func })
    -- Remaining groups render-markdown otherwise links by default;
    -- define them here so they survive `highlight clear` on scheme switch
    link("RenderMarkdownCodeInfo", "@label")
    link("RenderMarkdownCodeBorder", "RenderMarkdownCode")
    link("RenderMarkdownCodeFallback", "Normal")
    link("RenderMarkdownInlineHighlight", "RenderMarkdownCodeInline")
    link("RenderMarkdownSign", "SignColumn")
    link("RenderMarkdownIndent", "Whitespace")
    link("RenderMarkdownHtmlComment", "@comment")
    link("RenderMarkdownLink", "@markup.link.label")
    link("RenderMarkdownLinkTitle", "@markup.link")
    link("RenderMarkdownWikiLink", "RenderMarkdownLink")
    link("RenderMarkdownSuccess", "DiagnosticOk")
    link("RenderMarkdownInfo", "DiagnosticInfo")
    link("RenderMarkdownHint", "DiagnosticHint")
    link("RenderMarkdownWarn", "DiagnosticWarn")
    link("RenderMarkdownError", "DiagnosticError")
    hl("RenderMarkdownPadding", { fg = p.bg })
    for i = 1, 6 do
        link("RenderMarkdownQuote" .. i, "RenderMarkdownQuote")
    end

    -- ipynb.nvim (defaults link to Comment/Special/Number/Diagnostic*)
    hl("IpynbBorder", { fg = p.fg_dim })
    hl("IpynbBorderHover", { fg = p.special })
    hl("IpynbBorderActive", { fg = p.constant, bold = true })
    hl("IpynbExecCount", { fg = p.constant })
    hl("IpynbOutput", { fg = p.fg_dim })
    hl("IpynbOutputError", { fg = p.error })
    hl("IpynbExecuting", { fg = p.accent, bold = true })
    hl("IpynbQueued", { fg = p.fg_dim, italic = true })
    hl("IpynbHint", { fg = p.comment, italic = true })

    -- LuaSnip node extmarks (Luasnip<Node><state>)
    for _, node in ipairs({
        "Text", "Insert", "Choice", "Function", "Dynamic",
        "Snippet", "Exit", "Restore", "Visual",
    }) do
        hl("Luasnip" .. node .. "NodeActive", { bg = p.word_highlight })
        hl("Luasnip" .. node .. "NodePassive", { bg = p.bg_line })
        hl("Luasnip" .. node .. "NodeVisited", { bg = p.bg_line })
        hl("Luasnip" .. node .. "NodeUnvisited", { bg = p.bg_line })
        hl("Luasnip" .. node .. "NodeSnippetPassive", { bg = p.bg_panel })
    end
    hl("LuasnipSnippetActive", { bg = p.word_highlight })
    hl("LuasnipSnippetPassive", { bg = p.bg_panel })
    hl("LuasnipSnippetVisited", { bg = p.bg_line })
    hl("LuasnipSnippetUnvisited", { bg = p.bg_line })
    hl("LuasnipSnippetSnippetPassive", { bg = p.bg_panel })

    -- Mason -----------------------------------------------------------------
    hl("MasonHeader", { fg = p.accent_on, bg = p.accent, bold = true })
    hl("MasonHeaderSecondary", { fg = p.accent, bg = p.bg_panel })
    hl("MasonHighlight", { fg = p.string })
    hl("MasonHighlightBlock", { fg = p.fg, bg = p.selection_ui })
    hl("MasonHighlightBlockBold", { fg = p.accent_on, bg = p.accent, bold = true })
    hl("MasonMuted", { fg = p.fg_dim })
    hl("MasonMutedBlock", { fg = p.fg_dim, bg = p.bg_panel })
    hl("MasonMutedBlockBold", { fg = p.fg_dim, bg = p.bg_panel, bold = true })
    hl("MasonError", { fg = p.error, bold = true })
    hl("MasonWarning", { fg = p.accent, bold = true })
    hl("MasonHeading", { fg = p.fg, bold = true })
    hl("MasonHighlightSecondary", { fg = p.accent })
    hl("MasonHighlightBlockSecondary", { fg = p.accent_on, bg = p.accent })
    hl("MasonHighlightBlockBoldSecondary", { fg = p.accent_on, bg = p.accent, bold = true })
    hl("MasonLink", { fg = p.tag, underline = true })
    hl("MasonBackdrop", { bg = p.bg_sunk })
    hl("MasonNormal", { fg = p.fg_dim, bg = p.bg_popup })

    -- Terminal --------------------------------------------------------------
    vim.g.terminal_ansi_colors = vim.deepcopy(p.terminal)
    for i, color in ipairs(p.terminal) do
        vim.g["terminal_color_" .. (i - 1)] = color
    end
    vim.g.terminal_color_background = p.bg
    vim.g.terminal_color_foreground = p.fg

    vim.g.colors_name = name or ("ayu-" .. variant)
end

return M
