vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Plugins 
vim.pack.add({
    { src = "https://github.com/lewis6991/gitsigns.nvim" },
    { src = "https://github.com/stevearc/conform.nvim" },
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main", build = ":TSUpdate" },
    { src = "https://github.com/SmiteshP/nvim-navic" },
    { src = "https://github.com/nvim-lualine/lualine.nvim" },
    { src = "https://github.com/nvim-tree/nvim-web-devicons" },
    { src = "https://github.com/saghen/blink.cmp", version = "v1.10.2" },
    { src = "https://github.com/MeanderingProgrammer/render-markdown.nvim" },
    { src = "https://github.com/folke/snacks.nvim" },
    { src = "https://github.com/mason-org/mason.nvim" },
})

-- Colorscheme: hand-ported oxocarbon in colors/oxocarbon.lua (near-black,
-- carbonfox-inspired; syntax-forward italics/bold, see the file header).
-- Ayu is also hand-ported in colors/ayu*.lua + lua/ayu/{init,palette}.lua
-- (no ayu plugin): "ayu" follows 'background'; ayu-dark / ayu-mirage /
-- ayu-light pin a variant. Switch back with :colorscheme ayu*.
vim.cmd.colorscheme("oxocarbon")

-- snacks.nvim
local snacks_ok, snacks = pcall(require, "snacks")
if snacks_ok then
    snacks.setup({
        bigfile      = { enabled = true },
        notifier     = { enabled = true },
        indent       = { enabled = true },
        input        = { enabled = true },
        scroll       = { enabled = true },
        words        = { enabled = true },
        dashboard    = { 
            enabled = true,
            sections = {
                { section = "header" },
                { section = "keys", gap = 1, padding = 1 },
            },
        },
        picker       = {
            enabled = true,
            hidden = true,
            sources = {
                explorer = {
                    layout = { layout = { position = "right" } },
                },
            },
            -- <C-v> / <C-s> are the built-in vsplit/split keys, but many
            -- terminals swallow <C-v> as "paste" and send a bracketed-paste
            -- instead (which fails with E21 on the non-modifiable picker
            -- list). Keep the defaults and add terminal-safe alternates.
            win = {
                input = {
                    keys = {
                        ["<A-v>"] = { "edit_vsplit", mode = { "i", "n" } },
                        ["<A-s>"] = { "edit_split", mode = { "i", "n" } },
                    },
                },
                list = {
                    keys = {
                        ["v"] = "edit_vsplit",
                        ["s"] = "edit_split",
                        ["<A-v>"] = "edit_vsplit",
                        ["<A-s>"] = "edit_split",
                    },
                },
            },
        },
        explorer     = { enabled = true },
        animate      = { enabled = true },
        statuscolumn = { enabled = true },
    })
end

-- Options 
local opt = vim.opt

-- Keymaps 
local function map(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { silent = true, desc = desc })
end

opt.number         = true
opt.relativenumber = true
opt.signcolumn     = "yes"   -- always show; prevents layout shifts on diagnostics
opt.cursorline     = true
opt.guicursor      = ""
opt.mouse          = "a"
opt.termguicolors  = true
opt.scrolloff      = 8
opt.splitright     = true
opt.splitbelow     = true
opt.undofile       = true    -- persist undo history across sessions
opt.updatetime     = 250     -- faster CursorHold events (used by codelens, etc.)
opt.timeoutlen     = 300

-- Search
opt.ignorecase = true
opt.smartcase  = true        -- case-sensitive only when query has uppercase
opt.hlsearch   = true
opt.incsearch  = true

-- Indentation
opt.tabstop     = 4
opt.shiftwidth  = 4
opt.expandtab   = true
opt.smartindent = true

-- blink.cmp handles completion (setup below)

-- Diagnostics 
local sev = vim.diagnostic.severity

vim.diagnostic.config({
    severity_sort = true,
    float         = { border = "rounded" },
    virtual_text  = {
        severity = { min = sev.WARN }, -- only show warnings and above inline
    },
})

-- *.tf is detected as TinyFugue ("tf") for empty files; force Terraform
-- so terraform-ls attaches to new/empty *.tf files too.
vim.filetype.add({
    extension = {
        tf = "terraform",
    },
})

-- LSP 
-- ty: native uv integration covers uv projects (.venv discovery) and
-- PEP 723 inline scripts (per-script envs synced by ty itself).
-- useUv = "on" enables both project and script modes in one server.
-- Multi-file scripts: put [tool.ty.environment] root = ["."] inside the
-- entry script's inline metadata so sibling modules resolve.
vim.lsp.config("ty", {
    cmd          = { "ty", "server" },
    filetypes    = { "python" },
    root_markers = { "ty.toml", "pyproject.toml", ".git" },
    init_options = { experimental = { useUv = "on" } },
})

vim.lsp.config("gopls", {
    cmd          = { "gopls" },
    filetypes    = { "go", "gomod", "gowork" },
    root_markers = { "go.mod", "go.work", ".git" },
    settings     = {
        gopls = { gofumpt = true },
    },
})

vim.lsp.config("lua_ls", {
    cmd          = { "lua-language-server" },
    filetypes    = { "lua" },
    root_markers = { ".luarc.json", ".luarc.jsonc", ".git" },
    settings     = {
        Lua = {
            runtime   = { version = "LuaJIT" },
            workspace = {
                checkThirdParty = false,
                library       = { vim.env.VIMRUNTIME .. "/lua" },
            },
            telemetry = { enable = false },
        },
    },
})

local mason_ok, mason = pcall(require, "mason")
if mason_ok and pcall(require, "mason-registry") then
    mason.setup()
    -- LSP servers used by this config (Mason package name == binary name
    -- for each). Install/update manually with :MasonInstall <names>;
    -- there is no runtime auto-install on file open anymore. Servers
    -- whose binaries come from elsewhere (project-local tsc, cargo
    -- rust-analyzer, system clangd/terraform-ls) satisfy the check
    -- below via PATH, so they need no Mason install.
    local mason_servers = {
        "ty",
        "gopls",
        "lua-language-server",
        "typescript-language-server",
        "terraform-ls",
        "bash-language-server",
        "rust-analyzer",
        "clangd",
    }
    -- Warn once at startup if a configured server binary resolves
    -- nowhere on PATH (Mason bin, system, cargo, project-local).
    vim.schedule(function()
        local missing = {}
        for _, server in ipairs(mason_servers) do
            if vim.fn.exepath(server) == "" then
                table.insert(missing, server)
            end
        end
        if #missing > 0 then
            vim.notify(
                ("Missing LSP servers (%s) - install with :MasonInstall %s"):format(
                    table.concat(missing, ", "),
                    table.concat(missing, " ")
                ),
                vim.log.levels.WARN,
                { title = "Mason" }
            )
        end
    end)
end

-- blink.cmp capabilities for LSP
local blink_capabilities = (function()
    local ok, blink = pcall(require, "blink.cmp")
    return ok and blink.get_lsp_capabilities() or vim.lsp.protocol.make_client_capabilities()
end)()
vim.lsp.config("*", { capabilities = blink_capabilities })

-- TypeScript LSP, chosen by the project's own TypeScript major:
--   >= 7 : native `tsc --lsp --stdio` from node_modules/.bin/tsc
--   <  7 : typescript-language-server --stdio against the project's
--          typescript/lib (TS 5/6 tsc rejects --lsp, so the native
--          server exits immediately and no client ever attaches)
--   none : typescript-language-server with its bundled TypeScript
--          (project deps not installed yet; basic features only)
local function ts_major(root)
    if not root then return nil end
    local pj = io.open(vim.fs.joinpath(root, "node_modules", "typescript", "package.json"), "r")
    if not pj then return nil end
    local ok, decoded = pcall(vim.json.decode, pj:read("*a"))
    pj:close()
    local version = ok and decoded and decoded.version or nil
    return version and tonumber(version:match("^(%d+)")) or nil
end

vim.lsp.config("tsc", {
    cmd = function(dispatchers, config)
        local root = config and config.root_dir
        local major = ts_major(root)
        if major and major >= 7 then
            local bin = "tsc"
            local local_bin = vim.fs.joinpath(root, "node_modules", ".bin", "tsc")
            if vim.fn.executable(local_bin) == 1 then
                bin = local_bin
            end
            return vim.lsp.rpc.start({ bin, "--lsp", "--stdio" }, dispatchers)
        end
        local tls = vim.fn.exepath("typescript-language-server")
        if tls == "" then
            local mason_bin = vim.fs.joinpath(vim.fn.stdpath("data"), "mason", "bin", "typescript-language-server")
            tls = vim.fn.executable(mason_bin) == 1 and mason_bin or "typescript-language-server"
        end
        return vim.lsp.rpc.start({ tls, "--stdio" }, dispatchers)
    end,

    -- Point typescript-language-server at the project's own TypeScript
    -- lib so features/diagnostics match the project's compiler version.
    before_init = function(_, config)
        local root = config.root_dir
        local lib = root and vim.fs.joinpath(root, "node_modules", "typescript", "lib")
        config.init_options = {
            tsserver = { path = (lib and vim.fn.isdirectory(lib) == 1) and lib or nil },
        }
    end,

    filetypes = {
        "typescript",
        "javascript",
        "typescriptreact",
        "javascriptreact",
    },

    root_dir = function(bufnr, on_dir)
        local lockfiles = { "package-lock.json", "yarn.lock", "pnpm-lock.yaml", "bun.lockb", "bun.lock" }
        local project_root = vim.fs.root(bufnr, { lockfiles, { ".git" } })
        on_dir(project_root or vim.fn.getcwd())
    end,

    settings = {
        typescript = {
            inlayHints = {
                parameterNames = { enabled = "literals", suppressWhenArgumentMatchesName = true },
                parameterTypes = { enabled = true },
                variableTypes = { enabled = true },
                propertyDeclarationTypes = { enabled = true },
                functionLikeReturnTypes = { enabled = true },
                enumMemberValues = { enabled = true },
            },
        },
        javascript = {
            inlayHints = {
                parameterNames = { enabled = "literals", suppressWhenArgumentMatchesName = true },
                parameterTypes = { enabled = true },
                variableTypes = { enabled = true },
                propertyDeclarationTypes = { enabled = true },
                functionLikeReturnTypes = { enabled = true },
                enumMemberValues = { enabled = true },
            },
        },
    },
})

-- Terraform
vim.lsp.config("terraform-ls", {
    cmd          = { "terraform-ls", "serve" },
    filetypes    = { "terraform", "terraform-vars" },
    root_markers = { ".terraform", ".git" },
})

-- Bash
vim.lsp.config("bashls", {
    cmd          = { "bash-language-server", "start" },
    filetypes    = { "bash", "sh" },
    root_markers = { ".git" },
    settings     = {
        bashIde = { globPattern = "*@(.sh|.inc|.bash|.command)" },
    },
})

-- Rust
vim.lsp.config("rust_analyzer", {
    cmd          = { "rust-analyzer" },
    filetypes    = { "rust" },
    root_markers = { "Cargo.toml", "Cargo.lock", ".git" },
    settings     = {
        ["rust-analyzer"] = {
            cargo     = { allFeatures = true, loadOutDirsFromCheck = true, buildScripts = { enable = true } },
            check     = { command = "clippy" },
            procMacro = { enable = true },
        },
    },
})

-- C / C++
vim.lsp.config("clangd", {
    cmd          = { "clangd", "--background-index", "--clang-tidy", "--header-insertion=iwyu" },
    filetypes    = { "c", "cpp", "objc", "objcpp", "cuda" },
    root_markers = { "compile_commands.json", "compile_flags.txt", ".clangd", ".git" },
})

vim.lsp.enable({ "ty", "gopls", "lua_ls", "tsc", "terraform-ls", "bashls", "rust_analyzer", "clangd" })

-- Enable inlay hints and code lens when the server supports them
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if not client then
            return
        end

        -- Inlay hints
        if client:supports_method("textDocument/inlayHint") then
            vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
        end

        -- CodeLens
        if client:supports_method("textDocument/codeLens") then
            vim.lsp.codelens.enable(true, { bufnr = ev.buf })

            local codelens_group = vim.api.nvim_create_augroup(
                "lsp-codelens-" .. ev.buf,
                { clear = true }
            )

            vim.api.nvim_create_autocmd({
                "BufEnter",
                "BufWinEnter",
                "BufWritePost",
                "InsertLeave",
                "FocusGained",
            }, {
                group = codelens_group,
                buffer = ev.buf,
                callback = function()
                    vim.lsp.codelens.refresh()
                end,
            })
        end

        -- Reference highlighting is handled by snacks.words (enabled
        -- above), which drives the same documentHighlight requests.

        -- Navic breadcrumbs (setup once below with highlight=true; here
        -- only attach, and only for the first capable client per buffer)
        local ok, navic = pcall(require, "nvim-navic")
        if ok
            and client:supports_method("textDocument/documentSymbol")
            and not navic.get_data(ev.buf)
            then
                navic.attach(client, ev.buf)
            end
        end,
    })

-- blink.cmp
local blink_ok, blink = pcall(require, "blink.cmp")
if blink_ok then
    local kind_icons = {
        Text          = "\u{f0d18}",
        Method        = "\u{f06b1}",
        Function      = "\u{f0530}",
        Constructor   = "\u{f0bd7}",
        Field         = "\u{f0ba9}",
        Variable      = "\u{f0628}",
        Class         = "\u{f0ec6}",
        Interface     = "\u{f0f8a}",
        Module        = "\u{f0480}",
        Property      = "\u{f032b}",
        Unit          = "\u{f0493}",
        Value         = "\u{f0556}",
        Enum          = "\u{f02ad}",
        Keyword       = "\u{f03fe}",
        Snippet       = "\u{f0cce}",
        Color         = "\u{f0f3c}",
        File          = "\u{f0168}",
        Reference     = "\u{f0318}",
        Folder        = "\u{f0169}",
        EnumMember    = "\u{f02ad}",
        Constant      = "\u{f04d9}",
        Struct        = "\u{f0ec6}",
        Event         = "\u{f01ad}",
        Operator      = "\u{f0599}",
        TypeParameter = "\u{f0cec}",
    }

    blink.setup({
        keymap = {
            preset = "none",
            ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
            ["<CR>"] = { "accept", "fallback" },
            ["<Tab>"] = { "select_next", "fallback" },
            ["<S-Tab>"] = { "select_prev", "fallback" },
            ["<C-n>"] = { "select_next", "fallback" },
            ["<C-p>"] = { "select_prev", "fallback" },
        },
        appearance = {
            kind_icons = kind_icons,
        },
        completion = {
            list = { selection = { preselect = true, auto_insert = false } },
            menu = { border = "rounded" },
            documentation = {
                auto_show = true,
                window = { border = "rounded" },
            },
        },
        sources = {
            default = { "lsp", "path", "buffer" },
        },
        cmdline = { enabled = false },
    })
end

-- Formatting
local cf_ok, conform = pcall(require, "conform")
if cf_ok then
    conform.setup({
        formatters_by_ft = {
            lua    = { "stylua" },
            python = { "ruff_organize_imports", "ruff_format" },
            go     = { "gofmt" },
            javascript = { "prettierd", "prettier" },
            javascriptreact = { "prettierd", "prettier" },
            typescript = { "prettierd", "prettier" },
            typescriptreact = { "prettierd", "prettier" },
            json       = { "prettierd", "prettier" },
            yaml       = { "prettierd", "prettier" },
            markdown   = { "prettierd", "prettier" },
            terraform  = { "terraform_fmt" },
            ["terraform-vars"] = { "terraform_fmt" },
            sh = { "shfmt" },
            bash = { "shfmt" },
            rust = { "rustfmt" },
        },
    })
    local format_timers = {}
    local autosave_timers = {}
    local formatting = {}
    local autosaving = {}
    vim.api.nvim_create_autocmd("BufWritePre", {
        callback = function(args)
            -- Skip when a debounced cycle just formatted this buffer
            -- (the format cycle writes right after), and for pure
            -- autosaves (typing in insert mode must not format on
            -- every write; formatting happens on insert-leave and
            -- normal-mode edits instead).
            if not formatting[args.buf] and not autosaving[args.buf] then
                conform.format({ bufnr = args.buf, lsp_fallback = true })
            end
        end,
    })
    -- Format and autosave as you write:
    -- - InsertLeave/TextChanged: format (300ms debounce, skipped while
    --   the blink menu is open), then autosave if modified.
    -- - TextChangedI: autosave only (10ms debounce, no formatting;
    --   writing the buffer does not disturb completion or the cursor).
    -- The formatting/autosaving guards stop these cycles' own formats
    -- and writes from retriggering each other.
    local function schedule_format(bufnr)
        if formatting[bufnr] or autosaving[bufnr]
            or vim.bo[bufnr].buftype ~= ""
            or vim.bo[bufnr].filetype == ""
            or vim.api.nvim_buf_line_count(bufnr) > 20000 then
            return
        end
        local timer = format_timers[bufnr]
        if not timer then
            timer = vim.uv.new_timer()
            if not timer then return end
            format_timers[bufnr] = timer
        end
        timer:stop()
        timer:start(300, 0, vim.schedule_wrap(function()
            format_timers[bufnr] = nil
            timer:close()
            if not vim.api.nvim_buf_is_valid(bufnr) then return end
            local blink_ok, blink = pcall(require, "blink.cmp")
            if blink_ok and blink.is_visible() then return end
            formatting[bufnr] = true
            pcall(conform.format, { bufnr = bufnr, lsp_fallback = true, async = false })
            if vim.api.nvim_buf_is_valid(bufnr)
                and vim.bo[bufnr].modified
                and vim.api.nvim_buf_get_name(bufnr) ~= "" then
                pcall(vim.api.nvim_buf_call, bufnr, function()
                    vim.cmd("silent write")
                end)
            end
            formatting[bufnr] = nil
        end))
    end
    local function schedule_autosave(bufnr)
        if formatting[bufnr] or autosaving[bufnr]
            or vim.bo[bufnr].buftype ~= ""
            or vim.bo[bufnr].filetype == ""
            or vim.api.nvim_buf_get_name(bufnr) == "" then
            return
        end
        local timer = autosave_timers[bufnr]
        if not timer then
            timer = vim.uv.new_timer()
            if not timer then return end
            autosave_timers[bufnr] = timer
        end
        timer:stop()
        timer:start(10, 0, vim.schedule_wrap(function()
            autosave_timers[bufnr] = nil
            timer:close()
            if not vim.api.nvim_buf_is_valid(bufnr) or not vim.bo[bufnr].modified then return end
            autosaving[bufnr] = true
            pcall(vim.api.nvim_buf_call, bufnr, function()
                vim.cmd("silent write")
            end)
            autosaving[bufnr] = nil
        end))
    end
    vim.api.nvim_create_autocmd({ "InsertLeave", "TextChanged" }, {
        callback = function(args)
            schedule_format(args.buf)
        end,
    })
    vim.api.nvim_create_autocmd("TextChangedI", {
        callback = function(args)
            schedule_autosave(args.buf)
        end,
    })
    map("v", "<leader>lf", function()
        conform.format({ range = {
            start = vim.api.nvim_buf_get_mark(0, "<"),
            ["end"] = vim.api.nvim_buf_get_mark(0, ">"),
        }})
    end, "Format selection")
end

-- Treesitter (main branch API; nvim-treesitter.configs no longer exists)
local ts_ok, ts = pcall(require, "nvim-treesitter")
if ts_ok then
    ts.setup({
        install_dir = vim.fn.stdpath("data") .. "/site",
    })
    ts.install({ "lua", "python", "go", "bash", "json", "yaml", "markdown", "terraform", "hcl", "rust", "toml", "c", "cpp", "javascript", "typescript", "tsx" })
    vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
            if pcall(vim.treesitter.start, args.buf) then
                vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end
        end,
    })
end
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevel = 99
opt.foldlevelstart = 99
opt.foldenable = true

-- Git signs 
local gs_ok, gitsigns = pcall(require, "gitsigns")
if gs_ok then
    gitsigns.setup({
        on_attach = function(bufnr)
            local gs = package.loaded.gitsigns
            local function map(mode, l, r, desc)
                vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
            end
            map("n", "]h", gs.next_hunk,            "Next hunk")
            map("n", "[h", gs.prev_hunk,            "Prev hunk")
            map("n", "<leader>hs", gs.stage_hunk,   "Stage hunk")
            map("n", "<leader>hr", gs.reset_hunk,   "Reset hunk")
            map("n", "<leader>hp", gs.preview_hunk, "Preview hunk")
            map("n", "<leader>hb", gs.blame_line,   "Blame line")
        end,
    })
end

-- lualine
local lualine_ok, lualine = pcall(require, "lualine")
if lualine_ok then
    lualine.setup({
        options = {
            icons_enabled = true,
            theme = "auto",
            disabled_buftypes = { "terminal", "nofile", "prompt", "quickfix" },
            -- component_separators = { left = "|", right = "|" },
            -- section_separators = { left = "", right = "" },
        },
        sections = {
            lualine_a = { "mode" },
            lualine_b = { "branch", "diff" },
            lualine_c = { "filename", "diagnostics" },
            lualine_x = { "filetype" },
            lualine_y = { "progress" },
            lualine_z = { "location" },
        },
        tabline = {
            lualine_a = { {
                "buffers",
                show_filename_only = true,
                hide_filename_extension = false,
                show_modified_status = true,
                buffers_color = {
                    active   = "lualine_a_normal",
                    inactive = "lualine_c_normal",
                },
            } },
            lualine_b = {},
            lualine_c = {},
            lualine_x = {},
            lualine_y = {},
            lualine_z = {},
        },
    })
end

-- Render markdown
local rm_ok, render_markdown = pcall(require, "render-markdown")
if rm_ok then
    render_markdown.setup({
        file_types = { "markdown" },
    })
end




-- snacks picker
local picker_ok = pcall(require, "snacks")
if picker_ok then
    local pk = require("snacks").picker
    map("n", "<leader>ff", function() pk.files() end,       "Find files")
    map("n", "<leader>fg", function() pk.grep() end,        "Live grep")
    map("n", "<leader>t", function() pk.buffers() end, "List of open buffers" )
    map("n", "<leader>fh", function() pk.help() end,        "Help tags")
    map("n", "<leader>fd", function() pk.diagnostics() end, "Diagnostics")
    map("n", "<leader>p", function() pk.keymaps() end, "Select Keymap to run" ) 
end

-- Winbar breadcrumbs
local navic_ok_winbar, navic_winbar = pcall(require, "nvim-navic")
if navic_ok_winbar then
    -- highlight=true so NavicIcons*/NavicText colors from the
    -- colorscheme are actually used in the winbar (set up once here,
    -- not on every LspAttach)
    navic_winbar.setup({ highlight = true })
    vim.opt.winbar = "%{%v:lua.require'nvim-navic'.get_location()%}"
end

-- snacks explorer
local explorer_ok = pcall(require, "snacks")
if explorer_ok then
    map("n", "<leader>b", function() require("snacks").explorer.open() end, "Toggle file tree")
end

-- LSP extras (0.12 built-ins cover gra/grn/grr/gri/grt already)
map("n", "<leader>ld", vim.lsp.buf.definition,     "Go to definition")
map("n", "<leader>lh", function()
    vim.lsp.buf.hover({
        border = "rounded",
        focus = "always",
        max_width = 80,
        max_height = 20,
    })
end, "Hover docs")
map("n", "<leader>ls", vim.lsp.buf.signature_help, "Signature help")
map("n", "<leader>lf", function() if conform then conform.format({ lsp_fallback = true }) end end, "Format buffer")

-- Ctrl-Space triggers blink.cmp (configured above)

-- Diagnostics
map("n", "[d",        function() vim.diagnostic.jump({ count = -1 }) end, "Prev diagnostic")
map("n", "]d",        function() vim.diagnostic.jump({ count = 1 }) end,  "Next diagnostic")
map("n", "<leader>e", vim.diagnostic.open_float, "Diagnostic float")

-- Window navigation
map("n", "<C-h>", "<C-w>h", "Move to left window")
map("n", "<C-j>", "<C-w>j", "Move to lower window")
map("n", "<C-k>", "<C-w>k", "Move to upper window")
map("n", "<C-l>", "<C-w>l", "Move to right window")

-- Buffer navigation
map("n", "<leader><Tab>", "<Cmd>bnext<CR>", "Open next buffer")
map("n", "<leader><S-Tab>", "<Cmd>bprevious<CR>", "Open previous buffer")


-- Misc
map("n", "<Esc>",     "<cmd>nohlsearch<CR>", "Clear search highlight")
map("n", "<leader>w", function() require("workspace").switch() end, "Switch project/worktree")


