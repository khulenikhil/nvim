-- Ayu palette (https://ayutheme.com/) — hand-ported, no plugin required.
--
-- Values are the canonical ayu-colors / VS Code ayu resolved colors
-- (ayu-theme/ayu-colors `themes/*.yaml`, ayu-theme/vscode-ayu).
-- Colors that upstream defines with alpha over the editor background
-- (editor.fg, selections, indent guides, ...) are stored here already
-- blended to a solid hex, since Neovim highlight groups cannot carry
-- alpha. Semantic keys (markup, keyword, func, ...) are ayu's own names.
return {
    dark = {
        background = "dark",

        -- surfaces: editor bg is `surface.lift`, panels are `surface.base`
        bg          = "#10141C",
        bg_dark     = "#0D1017",
        bg_panel    = "#141821",
        bg_popup    = "#0F131A",
        bg_sunk     = "#010102",
        bg_line     = "#161A24",
        border      = "#1B1F29",

        -- text
        fg          = "#BFBDB6", -- editor.fg (74% #FCF8EC over bg)
        fg_dim      = "#5A6378", -- ui.fg (42% #C4D6FE over bg_dark)
        fg_faint    = "#41495A", -- line numbers (27% ui.fg over bg)
        comment     = "#5A6673",
        punct       = "#8A8A88", -- separators (52% editor.fg)

        -- editing chrome
        selection          = "#193155", -- editor.selection.active (.25 #3388FF)
        selection_inactive = "#212C3E",
        selection_ui       = "#1C212B", -- lists / popup selection
        indent             = "#242935",
        indent_active      = "#3F4757",
        find               = "#4C4126",
        find_inactive      = "#2E2B21",
        word_highlight     = "#18212E",
        bracket            = "#272C38",
        scrollbar          = "#2E3542",
        ignored            = "#343A48",

        -- syntax (ayu semantic roles, see ayutheme.com)
        markup   = "#F07178", -- emphasis, member variables
        operator = "#F29668",
        keyword  = "#FF8F40",
        func     = "#FFB454",
        special  = "#E6C08A", -- decorators, macros
        constant = "#D2A6FF",
        string   = "#AAD94C",
        regexp   = "#95E6CB",
        entity   = "#59C2FF", -- types and classes
        tag      = "#39BAE6",
        tag_delim = "#256781",

        -- accents / diagnostics / VCS
        accent   = "#E6B450",
        accent_on = "#765B24", -- dark text on accent
        error    = "#D95757",
        added    = "#70BF56",
        modified = "#73B8FF",
        removed  = "#F26D78",

        diff_add_bg    = "#1C2923",
        diff_del_bg    = "#2B1F27",
        diff_change_bg = "#1C2838",
        diff_add_bg_strong = "#233628",
        diff_del_bg_strong = "#3D262E",

        terminal = {
            "#1B1F29", "#F06B73", "#70BF56", "#FDB04C",
            "#4FBFFF", "#D0A1FF", "#93E2C8", "#C7C7C7",
            "#686868", "#F07178", "#AAD94C", "#FFB454",
            "#59C2FF", "#D2A6FF", "#95E6CB", "#FFFFFF",
        },
    },

    mirage = {
        background = "dark",

        bg          = "#242936",
        bg_dark     = "#1F2430",
        bg_panel    = "#282E3B",
        bg_popup    = "#1C212C",
        bg_sunk     = "#181C26",
        bg_line     = "#1A1F29",
        border      = "#171B24",

        fg          = "#CCCAC2", -- editor.fg (77% #FEFAEC over bg)
        fg_dim      = "#707A8C", -- ui.fg (45% #D3E3FC over bg_dark)
        fg_faint    = "#4B5362",
        comment     = "#6E7C8F",
        punct       = "#999998",

        selection          = "#2B4768", -- editor.selection.active (.25 #409FFF)
        selection_inactive = "#283850",
        selection_ui       = "#293040",
        indent             = "#363C4A",
        indent_active      = "#464D5D",
        find               = "#736950",
        find_inactive      = "#444340",
        word_highlight     = "#2B3546",
        bracket            = "#3C4351",
        scrollbar          = "#444B5A",
        ignored            = "#484F5E",

        markup   = "#F28779",
        operator = "#F29E74",
        keyword  = "#FFA659",
        func     = "#FFCD66",
        special  = "#D9BE98",
        constant = "#DFBFFF",
        string   = "#D5FF80",
        regexp   = "#95E6CB",
        entity   = "#73D0FF",
        tag      = "#5CCFE6",
        tag_delim = "#407C8E",

        accent   = "#FFCC66",
        accent_on = "#735923",
        error    = "#FF6666",
        added    = "#87D96C",
        modified = "#80BFFF",
        removed  = "#F27983",

        diff_add_bg    = "#303E3D",
        diff_del_bg    = "#3D333F",
        diff_change_bg = "#2F3B4E",
        diff_add_bg_strong = "#384C41",
        diff_del_bg_strong = "#4D3945",

        terminal = {
            "#171B24", "#F28273", "#87D96C", "#FCCA60",
            "#6ACDFF", "#DDBBFF", "#93E2C8", "#C7C7C7",
            "#686868", "#F28779", "#D5FF80", "#FFCD66",
            "#73D0FF", "#DFBFFF", "#95E6CB", "#FFFFFF",
        },
    },

    light = {
        background = "light",

        bg          = "#FCFCFC",
        bg_dark     = "#F8F9FA",
        bg_panel    = "#FAFAFA",
        bg_popup    = "#FFFFFF",
        bg_sunk     = "#EBEEF0",
        bg_line     = "#F0F1F3",
        border      = "#EAEDEF", -- ui.line (12% #6B7D8F over bg)

        fg          = "#5C6166", -- editor.fg (64% #020A12 over bg)
        fg_dim      = "#828E9F", -- ui.fg (48% #021A3C over bg_dark)
        fg_faint    = "#CCD1D7",
        comment     = "#ADAEB1",
        punct       = "#8C9093",

        selection          = "#D7E4F6", -- editor.selection.active (.15 #035BD6)
        selection_inactive = "#EAF1F9",
        selection_ui       = "#E4E7EB",
        indent             = "#E6E9EB",
        indent_active      = "#D2D6DC",
        find               = "#FFE294",
        find_inactive      = "#FEEFC8",
        word_highlight     = "#EEF3F8",
        bracket            = "#D8DBE0",
        scrollbar          = "#CCD1D7",
        ignored            = "#BDC4CD",

        markup   = "#F07171",
        operator = "#F2A191",
        keyword  = "#FA8532",
        func     = "#EBA400",
        special  = "#E59645",
        constant = "#A37ACC",
        string   = "#86B300",
        regexp   = "#4CBF99",
        entity   = "#22A4E6",
        tag      = "#55B4D4",
        tag_delim = "#A8D8E8",

        accent   = "#F29718",
        accent_on = "#7E4B01",
        error    = "#E65050",
        added    = "#6CBF43",
        modified = "#478ACC",
        removed  = "#FF7383",

        diff_add_bg    = "#EAF5E6",
        diff_del_bg    = "#FCEBED",
        diff_change_bg = "#E6EEF6",
        diff_add_bg_strong = "#DFF0D7",
        diff_del_bg_strong = "#FDE1E4",

        terminal = {
            "#000000", "#F06B6C", "#6CBF43", "#E7A100",
            "#21A1E2", "#A176CB", "#4ABC96", "#C7C7C7",
            "#686868", "#F07171", "#86B300", "#EBA400",
            "#22A4E6", "#A37ACC", "#4CBF99", "#D1D1D1",
        },
    },
}
